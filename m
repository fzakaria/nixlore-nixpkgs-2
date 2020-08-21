From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHCJS failing to build on x86_64-linux
Date: Fri, 21 Aug 2020 21:07:37 +0000
Message-ID: <95931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95931
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unable to build GHCJS on my x86_64-linux machine when building against the package set from NixOS/nixpkgs-channels 1d8018068278a717771e9ec4054dff1ebd3252b0. The GHCJS Nix definition is the same as HEAD on `master`.

**To Reproduce**
Steps to reproduce the behaviour:
```bash
# On an x86_64-linux machine:
nix-build -A haskell.compiler.ghcjs <path_to_nixpkgs>
```
**Expected behaviour**
Successfully builds GHCJS and creates `result`.

**Actual behaviour**
The build fails, and the following error is emitted to the terminal:
```
error: Package ‘ghcjs-8.6.0.1’ in /nix/store/a6wqbwdpls8b04ylz98b9cd8x9nww9h5-source/pkgs/development/compilers/ghcjs-ng/default.nix:66 is not supported on ‘x86_64-linux’, refusing to evaluate.
```
**Notify maintainers**
@ElvishJerricco

**Metadata**
Note that I am building GHCJS against NixOS/nixpkgs-channels commit: 1d8018068278a717771e9ec4054dff1ebd3252b0.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.18, NixOS, 20.03.2611.bb8f0cc2279 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2611.bb8f0cc2279"`
 - channels(dd): `"nixos-17.09-17.09.3269.14f9ee66e63"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95931
