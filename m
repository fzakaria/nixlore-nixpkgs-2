From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: distrobox read-only filesystem error
Date: Thu, 07 Sep 2023 01:07:50 +0000
Message-ID: <253756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253756
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying out a freshly installed distrobox, `distrobox enter` on any container fails. It seems to want to mount itself in the containers and fails because those binaries are in the read-only nix store.
```
 ❯ .nix-profile/bin/distrobox enter -v my-distrobox
+ '[' -z my-distrobox ']'
+ case "${container_manager}" in
+ command -v podman
+ command -v docker
+ container_manager=docker
+ command -v docker
+ '[' 1 -ne 0 ']'
+ container_manager='docker --log-level debug'
+ '[' 0 -ne 0 ']'
+ container_home=/home/drpyser
+ container_path=/run/wrappers/bin:/home/drpyser/.nix-profile/bin:/etc/profiles/per-user/drpyser/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/drpyser/bin:/home/drpyser/.local/bin
+ '[' 0 -ne 0 ']'
+ container_status=unknown
++ docker --log-level debug inspect --type container my-distrobox --format 'container_status={{.State.Status}};
        {{range .Config.Env}}{{if slice . 0 5 | eq "HOME="}}container_home={{slice . 5 | printf "%q"}};{{end}}{{end}}
        {{range .Config.Env}}{{if slice . 0 5 | eq "PATH="}}container_path={{slice . 5 | printf "%q"}}{{end}}{{end}}'
+ eval 'container_status=created;
        container_home="/home/drpyser";
        container_path="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"'
++ container_status=created
++ container_home=/home/drpyser
++ container_path=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
+ '[' created = unknown ']'
+ '[' created '!=' running ']'
+ printf 'Container %s is not running.\n' my-distrobox
Container my-distrobox is not running.
+ printf 'Starting container %s\n' my-distrobox
Starting container my-distrobox
+ printf 'run this command to follow along:\n\n'
run this command to follow along:

+ printf ' %s logs -f %s\n\n' 'docker --log-level debug' my-distrobox
 docker --log-level debug logs -f my-distrobox

++ date +%FT%T.%N%:z
+ log_timestamp=2023-09-06T20:56:33.%N%:z
+ docker --log-level debug start my-distrobox
Error response from daemon: error while creating mount source path '/run/current-system/sw/bin/distrobox-host-exec': mkdir /run/current-system/sw/bin/distrobox-host-exec: read-only file system
Error: failed to start containers: my-distrobox
+ rm -f /home/drpyser/.cache/.my-distrobox.fifo /home/drpyser/.cache/.my-distrobox.status
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. install nixpkgs.distrobox (currently v1.5.0.2)
2. `distrobox create`
3. `distrobox enter`

### Expected behavior
No read-only filesystem error. distrobox/docker should be able to mount those binaries read-only.

### Notify maintainers

@AtilaSaraiva

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/c86v7bv01y5abwvqaal669hz7n99fcxm-nix-info
copying path '/nix/store/c86v7bv01y5abwvqaal669hz7n99fcxm-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.20230819.4cdad15`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-21.11.337967.573603b7fdb, nixos-unstable"`
 - channels(drpyser): `"home-manager-21.11, nixos-21.11.337011.e7d63bd0d50, nixos-unstable-22.05pre363562.30d3d79b7d3, nixpkgs-22.05pre363562.30d3d79b7d3"`
 - nixpkgs: `/home/drpyser/.nix-defexpr/channels/nixpkgs````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253756
