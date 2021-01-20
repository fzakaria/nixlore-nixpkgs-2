From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mednaffe unable to find mednafen
Date: Wed, 20 Jan 2021 04:34:34 +0000
Message-ID: <110072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110072
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Launching mednaffe (GUI program) causes it to complain it cant find mednafen (CLI backend) despite both being in $PATH

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -i mednaffe
2. mednaffe

**Expected behavior**

mednaffe should find mednafen in PATH and immediately show the main UI.

**Additional context**

This was originally fixed by patching the source:
```  
  patchPhase = ''
    substituteInPlace src/mednaffe.c \
      --replace 'binpath = NULL' 'binpath = "${mednafen}/bin/mednafen"'
  '';
```
and then was replaced with:
```
  postInstall = "wrapProgram $out/bin/mednaffe --set PATH ${mednafen}/bin";
```
which does not work for me? Are there bigger GTK/glib PATH problems here? the code is using `g_find_program_in_path("mednafen")` and the wrapProgram looks good, is setting PATH.

When I originally packaged mednaffe I included the patchPhase but I did not document in the PR #14114 whether wrapProgram didn't work or whether it was just that I did not know it existed. but now it seems to have regressed. Can fix

**Notify maintainers**

@sheenobu @AndersonTorres @yegortimoshenko

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89, NixOS, 20.09.2618.352481146d8 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2618.352481146d8"`
 - channels(sheenobu): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mednaffe
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110072
