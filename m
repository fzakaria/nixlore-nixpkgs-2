From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Wed, 11 Nov 2026 22:07:36 +0000
Message-ID: <224332.c6808205286@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-6808205286
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is solved on master, at least with the open kernel module on Wayland (RTX 4000 Ada, driver 595.112.07, `NIXOS_OZONE_WL=1`)

```bash
$ timeout 10 chromium --ozone-platform=wayland --user-data-dir=$(mktemp -d) about:blank 2>&1 | grep -c MESA-LOADER
Terminated                 timeout 10 chromium --ozone-platform=wayland --user-data-dir=$(mktemp -d) about:blank 2>&1 | grep -c MESA-LOADER

nix shell nixpkgs#libva-utils -c vainfo 
Trying display: wayland
libva info: VA-API version 1.24.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.24 (libva 2.24.0)
vainfo: Driver version: VA-API NVDEC driver [direct backend]
vainfo: Supported profile and entrypoints
      VAProfileMPEG2Simple            : VAEntrypointVLD
      VAProfileMPEG2Main              : VAEntrypointVLD
      VAProfileVC1Simple              : VAEntrypointVLD
      VAProfileVC1Main                : VAEntrypointVLD
      VAProfileVC1Advanced            : VAEntrypointVLD
      VAProfileH264Main               : VAEntrypointVLD
      VAProfileH264High               : VAEntrypointVLD
      VAProfileH264ConstrainedBaseline: VAEntrypointVLD
      VAProfileJPEGBaseline           : VAEntrypointVLD
      VAProfileHEVCMain               : VAEntrypointVLD
      VAProfileVP8Version0_3          : VAEntrypointVLD
      VAProfileVP9Profile0            : VAEntrypointVLD
      VAProfileAV1Profile0            : VAEntrypointVLD
      VAProfileHEVCMain10             : VAEntrypointVLD
      VAProfileHEVCMain12             : VAEntrypointVLD
      VAProfileVP9Profile2            : VAEntrypointVLD
      VAProfileHEVCMain444            : VAEntrypointVLD
      VAProfileHEVCMain444_10         : VAEntrypointVLD
      VAProfileHEVCMain444_12         : VAEntrypointVLD
      VAProfileNone                   : VAEntrypointVideoProc

$ ls /run/opengl-driver/lib/gbm
dri_gbm.so  nvidia-drm_gbm.so
```

`chrome://gpu` also shows GPU compositing, OpenGL, WebGL and video decode as enabled.
