From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv: --hwdec=nvdec dont work in unstable
Date: Tue, 28 Feb 2023 19:33:11 +0000
Message-ID: <218859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218859
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

mpv with --hwdec=nvdec throws errors
```
[ffmpeg/video] h264: Cannot load libnvcuvid.so.1
[ffmpeg/video] h264: Failed loading nvcuvid.
[ffmpeg/video] h264: Failed setup for format cuda: hwaccel initialisation returned error.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Open h264 video with mpv from nixos-unstable (it is 7f5639fa3b68054ca0b062866dc62b22c3f11505 commit now)
2. Get errors

### Expected behavior
No errors printed

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Problem exists in current master (4a6cd14f37b22c9d2f90e3774b8ea9601025ad6b), unstable (7f5639fa3b68054ca0b062866dc62b22c3f11505)

But no issue on commit c2f4e0d0d154545f11fb9656584c6895040e6214 (last commit pkgs/applications/video/mpv dir was touched)

i tested this via `nix shell github:NixOS/nixpkgs/<commit>#mpv` and then open video (direct link to video - https://0x0.st/s/jPdDkhUx1W-W5saPzei__Q/HzN-.mp4)

### Notify maintainers

@AndersonTorres
@fpletz
@globin
@Ma27
@tadeokondrak

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.13-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230226.7f5639f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/store/glny4n684v2j01d43l5cy4qixxjarpi6-mzwhfnrlcij1iqvx52pjb8r699xdgvyi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218859
