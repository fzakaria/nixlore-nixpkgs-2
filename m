From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam remote play client / ffmpeg cannot use libs to do hardware decoding
Date: Wed, 15 Mar 2023 03:36:26 +0000
Message-ID: <221260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221260
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Remote play as a client should use hardware decoding on my system, but uses software encoding instead. 

### Steps to reproduce

Connect to a remote play server from Steam installed via `` programs.steam.enable = true;`` and run any game.  On my system, a Lenovo Thinkpad P51 (which has NVIDIA dedicated graphics) under X11 (not Wayland) with the ``hardware.nvidia.prime.sync.enable`` flag set to true such that it is only using the dedicated graphics, the server's ``streaming_log.txt`` reveals that software decoding is used, although the remote play client flag for "please try to use hardware decoding" is checked, due to a variety of failures having to do with ffmpeg.

```
[2023-03-14 21:02:16] >>> Client video decoder set to libavcodec software decoding with 4 threads
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: Successfully created a VDPAU device (OpenGL/VAAPI backend for VDPAU) on X11 display :0
[2023-03-14 21:02:16] CLIENT: VDPAU: Couldn't associate VDPAU surface with OpenGL texture
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: Trying to use DRM render node for device 0.
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: VA-API version 1.16.0
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg error: libva: dlopen of /run/opengl-driver/lib/dri/nvidia_drv_video.so failed: /home/chrism/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/libelf.so.1: version `ELFUTILS_1.7' not found (required by /nix/store/d9x0fdhdpigny7ndlbn7cpr40wknamxn-elfutils-0.188/lib/libdw.so.1)
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /usr/lib/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg error: libva: dlopen of /usr/lib/dri/nvidia_drv_video.so failed: /home/chrism/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/libelf.so.1: version `ELFUTILS_1.7' not found (required by /nix/store/d9x0fdhdpigny7ndlbn7cpr40wknamxn-elfutils-0.188/lib/libdw.so.1)
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /usr/lib32/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg error: libva: dlopen of /usr/lib32/dri/nvidia_drv_video.so failed: /usr/lib32/dri/nvidia_drv_video.so: wrong ELF class: ELFCLASS32
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /usr/lib/x86_64-linux-gnu/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /usr/lib/i386-linux-gnu/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: va_openDriver() returns -1
[2023-03-14 21:02:16] CLIENT: ffmpeg error: Failed to initialise VAAPI connection: -1 (unknown libva error).
[2023-03-14 21:02:16] CLIENT: CVAAPIAccelDRM: av_hwdevice_ctx_create() failed: -5
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: Opened VA display via X11 display :0.
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: VA-API version 1.16.0
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg error: libva: dlopen of /run/opengl-driver/lib/dri/nvidia_drv_video.so failed: /home/chrism/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/libelf.so.1: version `ELFUTILS_1.7' not found (required by /nix/store/d9x0fdhdpigny7ndlbn7cpr40wknamxn-elfutils-0.188/lib/libdw.so.1)
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /usr/lib/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg error: libva: dlopen of /usr/lib/dri/nvidia_drv_video.so failed: /home/chrism/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu/libelf.so.1: version `ELFUTILS_1.7' not found (required by /nix/store/d9x0fdhdpigny7ndlbn7cpr40wknamxn-elfutils-0.188/lib/libdw.so.1)
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /usr/lib32/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg error: libva: dlopen of /usr/lib32/dri/nvidia_drv_video.so failed: /usr/lib32/dri/nvidia_drv_video.so: wrong ELF class: ELFCLASS32
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /usr/lib/x86_64-linux-gnu/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: Trying to open /usr/lib/i386-linux-gnu/dri/nvidia_drv_video.so
[2023-03-14 21:02:16] CLIENT: ffmpeg verbose: libva: va_openDriver() returns -1
[2023-03-14 21:02:16] CLIENT: ffmpeg error: Failed to initialise VAAPI connection: -1 (unknown libva error).
[2023-03-14 21:02:16] CLIENT: CVAAPIAccelX11: av_hwdevice_ctx_create() failed
[2023-03-14 21:02:16] CLIENT: libavcodec software decoding with 4 threads

```

And the resut is software decoding being used on the client:

```
{
        "GameNameID"            "Halo Infinite"
        "appid"         "1240440"
        "TimeSubmitted"         "1678842567"
        "ResolutionX"           "1920"
        "ResolutionY"           "1080"
        "CaptureDescriptionID"          "Game polled D3D11 NV12 + NVENC H264"
        "DecoderDescriptionID"          "libavcodec software decoding with 4 threads"
        "BandwidthLimit"                "10000"
```

Note also that ``hardware.opengl.driSupport32Bit`` is true.

## Technical details

Output of  `nix-shell -p nix-info --run "nix-info -m"` .

- system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 22.11 (Raccoon), 22.11.2979.47c00341629`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221260
