From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Sun, 27 Dec 2020 04:46:51 +0000
Message-ID: <101651.c751425914@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-751425914
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to cross-compile Nix itself for riscv64:
```nix
with (import <nixpkgs> {
  overlays = [
    (self: super: {
      coreutils = super.coreutils.overrideAttrs (old: {
        # https://github.com/gentoo/gentoo/raw/1070aa3245b38881a050507e365a2c9c60c23534/sys-apps/coreutils/files/coreutils-8.32-ls-restore-8.31-behavior.patch
        patches = old.patches ++ [ ./coreutils-8.32-ls-restore-8.31-behavior.patch ];
      });
    })
  ];
}).pkgsCross.riscv64;
nix.override {
  boost = boost17x;
}
```
Run under QEMU user mode, I would expect most things to behave as if we were compiling natively on RISC-V:
```
$ rvnix=/nix/store/42mk9y9x26rr06lymdw2f58lkar4x53v-nix-2.3.10-riscv64-unknown-linux-gnu/bin/
$ $rvnix/nix-instantiate --eval -E "builtins.currentSystem"
"riscv64-linux"
```
However, when building NixOS, I received the same error as @malte-v. Digging deeper reveals it's actually from `stdenv.cc`.

  Edit: I'm mistaken about what's going on. I'll try some more stuff before posting anything.
We can quickly check by adding trace prints to `pkgs/stdenv/generic/make-derivation.nix`:
```
name = "${lib.debug.traceVal attrs.pname}-${lib.debug.traceVal attrs.version}";
```
Building NixOS then gives me:
```
trace: systemd
trace: 247.2
trace: gettext
trace: 0.21
trace: curl
trace: 7.74.0
trace: openssl
trace: 1.1.1i
trace: cc-native
trace: null
error: while evaluating the attribute 'config.system.build.toplevel' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/nixos/modules/system/activation/top-level.nix:294:5:
[rest of log]
```
And indeed, building `stdenv.cc` yielded the same problem, but this time with a more helpful traceback:
```
$ $rvnix/nix-build cc.nix --show-trace
trace: linux-headers
trace: 5.9.8
trace: cc-native
trace: null
error: while evaluating the attribute 'cc' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/stdenv/generic/default.nix:163:14:
while evaluating the attribute 'gcc' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/top-level/all-packages.nix:9080:3:
while evaluating 'addMetaAttrs' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/lib/meta.nix:15:28, called from /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/top-level/all-packages.nix:9248:10:
while evaluating 'wrapCC' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/top-level/all-packages.nix:10347:12, called from /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/top-level/all-packages.nix:9248:19:
while evaluating 'wrapCCWith' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/top-level/all-packages.nix:10321:5, called from /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/top-level/all-packages.nix:10347:16:
while evaluating 'callPackageWith' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/lib/customisation.nix:117:35, called from /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/top-level/all-packages.nix:10335:7:
while evaluating 'makeOverridable' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/lib/customisation.nix:67:24, called from /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/lib/customisation.nix:69:16:
while evaluating the attribute 'buildInputs' of the derivation 'glibc-2.32-10-riscv64-unknown-linux-gnu' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:198:11:
while evaluating the attribute 'depsBuildBuild' of the derivation 'linux-headers-5.9.8' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
while evaluating the derivation attribute 'name' at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:11:
cannot coerce null to a string, at /home/zhaofeng/Git/fleet/nix/deps/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:19
```
(My Nixpkgs is pinned at [`84917aa`](https://github.com/NixOS/nixpkgs/tree/84917aa00bf23c88e5874c683abe05edb0ba4078))

Well, `cc-native` is being used as we don't have bootstrap binaries for `riscv64`, and the version will indeed be null given how [cc-wrapper](https://github.com/NixOS/nixpkgs/blob/84917aa00bf23c88e5874c683abe05edb0ba4078/pkgs/build-support/cc-wrapper/default.nix#L114) is [called](https://github.com/NixOS/nixpkgs/blob/84917aa00bf23c88e5874c683abe05edb0ba4078/pkgs/stdenv/native/default.nix#L128-L140) from `pkgs/stdenv/native/default.nix`. The same story applies to `cc.bintools`.

Any idea on how to fix this cleanly? Changing null to some dummy value in `cc-wrapper` will not help, as packages still depend on `stdenv.cc.cc` being valid.
