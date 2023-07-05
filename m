From: "osalbahr" <osalbahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: distrobox: does not support macOS (Darwin)
Date: Wed, 05 Jul 2023 17:10:19 +0000
Message-ID: <241720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241720
X-GitHub-Login: osalbahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Distrobox does not work on macOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p distrobox`
2. `distrobox enter`

### Expected behavior

A distrobox is created and entered.

### Screenshots
1. `nix-shell -p distrobox`
```console
dracula@REDACTED ~ % nix-shell -p distrobox

[nix-shell:~]$ distrobox enter
Missing dependency: we need a container manager.
Please install one of podman or docker.
You can follow the documentation on:
	man distrobox-compatibility
or:
	https://github.com/89luca89/distrobox/blob/main/docs/compatibility.md

```
2. `nix-shell -p distrobox podman`
```console
dracula@REDACTED ~ % nix-shell -p distrobox podman

[nix-shell:~]$ distrobox enter
Error: inspecting object: no such container "my-distrobox"
Cannot find container my-distrobox
Create it now, out of image registry.fedoraproject.org/fedora-toolbox:38? [Y/n]: y
Creating the container with command:
  /nix/store/fnq0wrsgzz354xg4sxfnp4hg70pbl81q-distrobox-1.5.0.2/bin/distrobox-create -i registry.fedoraproject.org/fedora-toolbox:38 -n my-distrobox
Creating 'my-distrobox' using image registry.fedoraproject.org/fedora-toolbox:3Error: statfs /nix/store/fnq0wrsgzz354xg4sxfnp4hg70pbl81q-distrobox-1.5.0.2/bin/distrobox-init: no such file or directory
 [ ERR ]
Container my-distrobox is not running.
Starting container my-distrobox
run this command to follow along:

 podman logs -f my-distrobox

Error: no container with name or ID "my-distrobox" found: no such container

[nix-shell:~]$ podman logs -f my-distrobox
Error: no container with name or ID "my-distrobox" found: no such container

```
3, `nix-shell -p distrobox docker`
```console
dracula@REDACTED ~ % nix-shell -p distrobox docker

[nix-shell:~]$ distrobox enter
Error: No such container: my-distrobox
Cannot find container my-distrobox
Create it now, out of image registry.fedoraproject.org/fedora-toolbox:38? [Y/n]: 
Creating the container with command:
  /nix/store/fnq0wrsgzz354xg4sxfnp4hg70pbl81q-distrobox-1.5.0.2/bin/distrobox-create -i registry.fedoraproject.org/fedora-toolbox:38 -n my-distrobox
Creating 'my-distrobox' using image registry.fedoraproject.org/fedora-toolbox:3Error response from daemon: make cli opts(): making volume mountpoint for volume /nix/store/fnq0wrsgzz354xg4sxfnp4hg70pbl81q-distrobox-1.5.0.2/bin/distrobox-export: mkdir /nix: operation not permitted
 [ ERR ]
Container my-distrobox is not running.
Starting container my-distrobox
run this command to follow along:

 docker logs -f my-distrobox

Error response from daemon: no container with name or ID "my-distrobox" found: no such container
Error: failed to start containers: my-distrobox

[nix-shell:~]$ docker logs -f my-distrobox
Error: No such container: my-distrobox

```
### Additional context

The upstream does not support macOS (Darwin) [89luca89/distrobox#36: [Feature] MacOS host support](https://github.com/89luca89/distrobox/issues/36). I'm not sure why https://search.nixos.org/packages?show=distrobox displays [x86_64-darwin](https://hydra.nixos.org/job/nixos/release-23.05/nixpkgs.distrobox.x86_64-darwin) (and [aarch64-darwin](https://hydra.nixos.org/job/nixos/release-23.05/nixpkgs.distrobox.aarch64-darwin)) under Platforms.

### Notify maintainers

@AtilaSaraiva @r-ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
dracula@REDACTED ~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Note: I'm actually not on `macOS 10.16` but running the latest, `macOS Ventura 13.4.1`.
```console
dracula@REDACTED ~ % nix-shell -p hyfetch                     

[nix-shell:~]$ neowofetch
                    c.'          dracula@Osamas-MacBook-Pro 
                 ,xNMM.          -------------------------- 
               .OMMMMo           OS: macOS Ventura 13.4.1 (22F82) x86_64 
               lMM"              Host: MacBook Pro (13-inch, 2017, Two Thunderbolt 3 ports) 
     .;loddo:.  .olloddol;.      Kernel: 22.5.0 
   cKMMMMMMMMMMNWMMMMMMMMMM0:    Uptime: 11 hours, 32 mins 
 .KMMMMMMMMMMMMMMMMMMMMMMMWd.    Shell: bash 5.2.15 
 XMMMMMMMMMMMMMMMMMMMMMMMX.      Resolution: 2560x1600 
;MMMMMMMMMMMMMMMMMMMMMMMM:       DE: Aqua () 
:MMMMMMMMMMMMMMMMMMMMMMMM:       WM: Quartz Compositor 
.MMMMMMMMMMMMMMMMMMMMMMMMX.      WM Theme: Blue (Dark) 
 kMMMMMMMMMMMMMMMMMMMMMMMMWd.    Terminal: Apple_Terminal 
 'XMMMMMMMMMMMMMMMMMMMMMMMMMMk   Terminal Font: SFMono-Regular 11 
  'XMMMMMMMMMMMMMMMMMMMMMMMMK.   CPU: Intel i5-7360U (4) @ 2.30GHz 
    kMMMMMMMMMMMMMMMMMMMMMMd     GPU: Intel Iris Plus Graphics 640 
     ;KMMMMMMMWXXWMMMMMMMk.      Memory: 6798.67 MiB / 8192.00 MiB 
       "cooc*"    "*coo'"
                                                         
                                                         


```
https://github.com/NixOS/nixpkgs/assets/54853250/6d2878b4-a165-4f8e-b2db-1ad745fe893d

Related issue: nixpkgs podman and qemu on darwin don't play well together #169118

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241720
