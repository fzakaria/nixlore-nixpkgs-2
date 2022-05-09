From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs28Packages.pdf-tools fails to build
Date: Mon, 09 May 2022 11:52:03 +0000
Message-ID: <172178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172178
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The emacs package `pdf-tools` fails to build against the poppler version introduced in #167372. See upstream issue vedang/pdf-tools#102.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build '.#emacs28Packages.pdf-tools'`

### Expected behavior
`pdf-tools` should build

### Additional context
Build log:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/bnmp9v1x04475y1a14vdidmfqz4klpaw-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Using Emacs 28.1
cd server && ./autogen.sh
Running autoreconf...
configure.ac:15: installing './ar-lib'
configure.ac:11: installing './compile'
configure.ac:78: installing './config.guess'
configure.ac:78: installing './config.sub'
configure.ac:6: installing './install-sh'
configure.ac:6: installing './missing'
Makefile.am: installing './depcomp'
cd server && ./configure -q
configure: error: cannot find necessary  poppler-private header (see README.org)
```
### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.3-zen1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.336344.6f80a5e8ec4"`
 - channels(corin): `"nixos-22.05pre360796.73ad5f9e147"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172178
