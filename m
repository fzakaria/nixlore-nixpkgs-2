From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg{,_{4,5}}-headless: init
Date: Sun, 16 Oct 2022 14:39:44 +0000
Message-ID: <196263.rc996450737@nixpkgs.nixlore.dev>
In-Reply-To: <196263.rc996448406@nixpkgs.nixlore.dev>
References: <196263@nixpkgs.nixlore.dev> <196263.rc996448406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196263#discussion_r996450737
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18421,9 +18421,28 @@ with pkgs;
> [...]
> +
> +  ffmpeg_5-headless = callPackage ../development/libraries/ffmpeg/5.nix {
> +    inherit (darwin.apple_sdk.frameworks) Cocoa CoreMedia VideoToolbox;
> +
> +    sdlSupport = false;
> +    vdpauSupport = false;
> +    pulseaudioSupport = false;
> +    libva = libva-minimal;

Yep:
```
[AVHWDeviceContext @ 0x18484c0] Trying to use DRM render node for device 0.
[AVHWDeviceContext @ 0x18484c0] libva: VA-API version 1.15.0
[AVHWDeviceContext @ 0x18484c0] libva: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
[AVHWDeviceContext @ 0x18484c0] libva: Found init function __vaDriverInit_1_15
[AVHWDeviceContext @ 0x18484c0] libva: va_openDriver() returns 0
[AVHWDeviceContext @ 0x18484c0] Initialised VAAPI connection: version 1.15
[AVHWDeviceContext @ 0x18484c0] Format 0x41524742 -> bgra.
[AVHWDeviceContext @ 0x18484c0] Format 0x42475241 -> argb.
[AVHWDeviceContext @ 0x18484c0] Format 0x41424752 -> rgba.
...
...
[h264 @ 0x190d640] nal_unit_type: 8(PPS), nal_ref_idc: 3
[h264 @ 0x190d640] nal_unit_type: 5(IDR), nal_ref_idc: 3
[h264 @ 0x190d640] Format vaapi chosen by get_format().
[h264 @ 0x190d640] Format vaapi requires hwaccel initialisation.
[h264 @ 0x190d640] Considering format 0x3231564e -> nv12.
[h264 @ 0x190d640] Picked nv12 (0x3231564e) as best match for yuv420p.
[AVHWFramesContext @ 0x7f26b8049900] Created surface 0.
[AVHWFramesContext @ 0x7f26b8049900] Direct mapping possible.
[AVHWFramesContext @ 0x7f26b8049900] Created surface 0x1.
[AVHWFramesContext @ 0x7f26b8049900] Created surface 0x2.
[AVHWFramesContext @ 0x7f26b8049900] Created surface 0x3.
```

`./result-bin/bin/ffmpeg -loglevel trace -hwaccel vaapi -i ~/Videos/h264test.mp4 -f null -`

EDIT: works on both 4 and 5
