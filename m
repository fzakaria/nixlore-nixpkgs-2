From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `yt-dlp` won't build on a headless box
Date: Sat, 02 Jul 2022 18:29:01 +0000
Message-ID: <179938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179938
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using 22.05 on a computer with no x11 or wayland, `yt-dlp` fails to build because SDL2 tries to pull in a bunch of wayland dependencies. The dependency chain seems to be yt-dlp -> ffmpeg -> SDL2 -> libdecor

The SDL2 commit seems to be: https://github.com/NixOS/nixpkgs/commit/baee63f5e1af6d6a16fc0d3bd993673ecc689e00

### Steps To Reproduce
Steps to reproduce the behavior:
1. use 22.05
2. include yt-dlp in system packages, but without wayland or x11
3. `nixos-rebuild switch` fails

### Expected behavior
I'd expect to install yt-dlp 


### Notify maintainers
@cpages @SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[micas@mucho:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev
copying path '/nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.05 (Quokka), 22.05.1322.915f5a5b3cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05.1322.915f5a5b3cc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179938
