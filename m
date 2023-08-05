From: "stessaris" <stessaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jupyterlab is missing Terminal from Launcher
Date: Sat, 05 Aug 2023 10:03:23 +0000
Message-ID: <247317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247317
X-GitHub-Login: stessaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The JupyterLab installed from `pkgs.python3Packages.jupyterlab` (I tried both the stable and unstable versions, on Linux and Darwin) is missing the Terminal from the launcher window.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run JupyterLab with `nix-shell -p python3Packages.jupyterlab --run 'jupyter lab'`
2. The *Launcher* tab doesn't include the *Terminal* launcher:
https://github.com/NixOS/nixpkgs/assets/39191293/54af8831-21d2-4ac0-b9ab-bd39bd28cf23

### Expected behavior

Terminal should be available, as it is when installed via `pip` in a *venv*:
```console
$ pipenv install jupyterlab
$ pipenv run jupyter lab
```
https://github.com/NixOS/nixpkgs/assets/39191293/fd485da4-b0f1-48cc-9436-143b425416fd

### Notify maintainers

@dotlambda @zimbatm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/gx4rfmwphfpgs10p4dgksb0i250j2r68-nix-info
  /nix/store/l234yf3gy544bp9a3xxagyb6gps7flgr-DarwinTools-1
copying path '/nix/store/l234yf3gy544bp9a3xxagyb6gps7flgr-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/gx4rfmwphfpgs10p4dgksb0i250j2r68-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247317
