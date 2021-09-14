From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsCross.aarch64-multiplatform.gcc` is broken on `aarch64-darwin`
Date: Tue, 14 Sep 2021 18:54:15 +0000
Message-ID: <137877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137877
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nix -L build nixpkgs#pkgsCross.aarch64-multiplatform.gcc` fails while building `aarch64-unknown-linux-gnu-stage-final-gcc-debug-11.1.0` with log messages:

```console
...
configure: error: conditional "ENABLE_DARWIN_AT_RPATH" was never defined.
Usually this means the macro was only invoked conditionally.
```

### Other notes

CC: @bobrik, based on 4aa95e33121c316c5b34031bb08106d2dc113e38 / credit for [this line](https://github.com/NixOS/nixpkgs/blame/2a58c796aae69a2d89acab70d83ec86c5c775fd2/pkgs/development/compilers/gcc/11/default.nix#L75), in case you have by chance already tangled with this...

### Metadata

```console
[user@system:~]$ $ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210914_275cb44`
 - channels(root): `"nixpkgs-21.11pre302272.fd16fa6805e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gcc11
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137877
