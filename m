From: "kidmose" <kidmose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38Packages.notify-py broken: alsa-utils-1.2.4 not supported on x86_64-darwin
Date: Mon, 19 Apr 2021 12:16:10 +0000
Message-ID: <119863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119863
X-GitHub-Login: kidmose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`python38Packages.notify-py` fails on darwin because it erroneously requires alsa-utils.

**To Reproduce**
Steps to reproduce the behavior:
1. With nix on macos BigSur 11.2.3, run `nix-shell -p python38Packages.notify-py`
2. Observe error: `error: Package ‘alsa-utils-1.2.4’ in /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/pkgs/os-specific/linux/alsa-utils/default.nix:25 is not supported on ‘x86_64-darwin’, refusing to evaluate.`

**Expected behavior**
I expected a shell to appear (with notify-py available in python)

**Screenshots**
```
user@machine:~$ uname -a
Darwin user.local 20.3.0 Darwin Kernel Version 20.3.0: Thu Jan 21 00:07:06 PST 2021; root:xnu-7195.81.3~1/RELEASE_X86_64 x86_64
user@machine:~$ nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
nixpkgs-darwin https://nixos.org/channels/nixpkgs-20.09-darwin
```
```
user@machine:~$ nix-shell 'nixpkgs' -p python38Packages.notify-py
error: undefined variable 'nixpkgs' at (string):1:94
(use '--show-trace' to show detailed location information)
user@machine:~$ nix-shell '<nixpkgs>' -p python38Packages.notify-py
error: Package ‘alsa-utils-1.2.4’ in /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/pkgs/os-specific/linux/alsa-utils/default.nix:25 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
```
user@machine:~$ nix-shell '<nixpkgs-darwin>' -p python38Packages.notify-py
error: Package ‘alsa-utils-1.2.4’ in /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/pkgs/os-specific/linux/alsa-utils/default.nix:25 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
```
user@machine:~$ nix-shell --show-trace -p python38Packages.notify-py
error: while evaluating the attribute 'buildInputs' of the derivation 'shell' at /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'out.outPath' at /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/lib/customisation.nix:156:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python3.8-notify_py-0.3.1' at /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:197:11:
while evaluating the attribute 'handled' at /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/pkgs/stdenv/generic/check-meta.nix:300:7:
while evaluating 'handleEvalIssue' at /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/pkgs/stdenv/generic/check-meta.nix:188:38, called from /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/pkgs/stdenv/generic/check-meta.nix:301:14:
Package ‘alsa-utils-1.2.4’ in /nix/store/9jrk2gwja3asxmpx2krrlg94vzqv9p0b-nixpkgs-21.05pre283043.f0efbe21f9a/nixpkgs/pkgs/os-specific/linux/alsa-utils/default.nix:25 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.
```
**Additional context**

**Notify maintainers**
@austinbutler

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(egk): `"nixpkgs-21.05pre283043.f0efbe21f9a, nixpkgs-darwin-20.09pre246617.b2a189a8618"`
 - nixpkgs: `/Users/egk/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119863
