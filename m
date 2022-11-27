From: "gvegidy" <gvegidy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run: $OWD variable not set
Date: Sun, 27 Nov 2022 19:37:32 +0000
Message-ID: <203330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203330
X-GitHub-Login: gvegidy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running an AppImage binary with `appimage-run`, the $OWD environment variable is not populated.

OWD is one of the environment variables that are usually populated by the AppImage runtime. Several AppImages expect it to be set to work correctly. OWD contains the path to working directory at the time the AppImage is called
https://docs.appimage.org/packaging-guide/environment-variables.html

### Steps To Reproduce
Steps to reproduce the behavior:
1. NixOS 22.05
2. Install appimage-run
3. `appimage-run owdtest.AppImage`
4. Result: `line 5: OWD: unbound variable`

owdtest is attached, it has to be `gunzip`'ed:
[owdtest.AppImage.gz](https://github.com/NixOS/nixpkgs/files/10099048/owdtest.AppImage.gz)

### Expected behavior
`ls` is executed for the current working directory, no unbound variable error.

### Notify maintainers
@symphorien
@prusnak

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.05 (Quokka), 22.05.4338.695b3515251`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203330
