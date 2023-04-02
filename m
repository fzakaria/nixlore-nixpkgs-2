From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: --hwdec=nvdec dont work in unstable
Date: Sun, 02 Apr 2023 00:02:24 +0000
Message-ID: <218859.c1493176459@nixpkgs.nixlore.dev>
In-Reply-To: <218859@nixpkgs.nixlore.dev>
References: <218859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218859#issuecomment-1493176459
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May 31st, the problem appears to have been solved by https://github.com/NixOS/nixpkgs/pull/217044. Closing the issue, feel free to follow up

```bash
❯ # Mpv from a two weeks old nixos-unstable. Can reproduce the nvcuvid error
❯ readlink -f $(which mpv)
/nix/store/maqw3rlx5sq60hkflm40n6lg5j0k7w1m-mpv-with-scripts-0.35.1/bin/mpv
❯ mpv --hwdec=nvdec nix-du-xdot-2.mp4
Error parsing option cache-default (option not found)
/home/ss/.config/mpv/mpv.conf:3: setting option cache-default='4000000' failed.
 (+) Video --vid=1 (*) (h264 3828x2108 10.000fps)
[ffmpeg/video] h264: Cannot load libnvcuvid.so.1
[ffmpeg/video] h264: Failed loading nvcuvid.
[ffmpeg/video] h264: Failed setup for format cuda: hwaccel initialisation returned error.
VO: [gpu] 3828x2108 yuv420p
V: 00:00:00 / 00:00:41 (0%)

Exiting... (Quit)
❯ nix shell --expr '(import (builtins.getFlake github:NixOS/nixpkgs/master) { config = { cudaSupport = true; allowUnfree = true; }; }).mpv' --impure
❯ mpv --hwdec=nvdec nix-du-xdot-2.mp4
Error parsing option cache-default (option not found)
/home/ss/.config/mpv/mpv.conf:3: setting option cache-default='4000000' failed.
 (+) Video --vid=1 (*) (h264 3828x2108 10.000fps)
[ffmpeg/video] h264: Cannot load libnvcuvid.so.1
[ffmpeg/video] h264: Failed loading nvcuvid.
[ffmpeg/video] h264: Failed setup for format cuda: hwaccel initialisation returned error.
VO: [gpu] 3828x2108 yuv420p
V: 00:00:00 / 00:00:41 (0%)

Exiting... (Quit)
```
