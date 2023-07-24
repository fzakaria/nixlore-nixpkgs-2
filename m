From: "viscountexx" <viscountexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OBS Studio Pathing Issue With obslua and obspython
Date: Mon, 24 Jul 2023 19:51:54 +0000
Message-ID: <245235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245235
X-GitHub-Login: viscountexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
OBS 29.02 seems to be unable to actually reach its obspython and obslua modules. It appears to be an issue with the pathing, as if I start OBS from a terminal while inside the nix store entry, specifically in /lib/obs-scripting within it, it's able to load these packages.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install OBS 29.02 via systemPackages.
2. Open it and attempt to load any script.
3. Lua scripts fail loudly, Python scripts fail at OBS start.
4. To workaround, close OBS, open a terminal, navigate to the nix store (`realpath (which obs)` or whatever)
5. cd into lib/obs-scripting
6. Run obs in the terminal.
7. Observe as OBS scripts finally work.

### Expected behavior
OBS scripting not being dependent on current working directory?

### Additional context
I'm managing plugins through home-manager, but that shouldn't affect anything.

### Notify maintainers

@jb55 @MP2E @deviant @miangraham

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/br763lxj2wsi7qay03kc8ycwq6gdg2kj-nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245235
