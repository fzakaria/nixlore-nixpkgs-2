From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox does not take advantage of hardware acceleration even when aviable
Date: Thu, 27 Jan 2022 21:53:40 +0000
Message-ID: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Firefox would not take advantage of hardware acceleration, even through 
```
nix shell nixpkgs#libva-utils -c vainfo              
def-matcher: command not found
warning: unknown experimental feature 'ca-references'
libva info: VA-API version 1.13.0
libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
libva info: Found init function __vaDriverInit_1_13
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.13 (libva 2.13.0)
vainfo: Driver version: Mesa Gallium driver 21.3.3 for AMD RENOIR (DRM 3.44.0, 5.16.2, LLVM 13.0.0)
vainfo: Supported profile and entrypoints
      VAProfileMPEG2Simple            : VAEntrypointVLD
      VAProfileMPEG2Main              : VAEntrypointVLD
      VAProfileVC1Simple              : VAEntrypointVLD
      VAProfileVC1Main                : VAEntrypointVLD
      VAProfileVC1Advanced            : VAEntrypointVLD
      VAProfileH264ConstrainedBaseline: VAEntrypointVLD
      VAProfileH264ConstrainedBaseline: VAEntrypointEncSlice
      VAProfileH264Main               : VAEntrypointVLD
      VAProfileH264Main               : VAEntrypointEncSlice
      VAProfileH264High               : VAEntrypointVLD
      VAProfileH264High               : VAEntrypointEncSlice
      VAProfileHEVCMain               : VAEntrypointVLD
      VAProfileHEVCMain               : VAEntrypointEncSlice
      VAProfileHEVCMain10             : VAEntrypointVLD
      VAProfileHEVCMain10             : VAEntrypointEncSlice
      VAProfileJPEGBaseline           : VAEntrypointVLD
      VAProfileVP9Profile0            : VAEntrypointVLD
      VAProfileVP9Profile2            : VAEntrypointVLD
      VAProfileNone                   : VAEntrypointVideoProc
```
And the suggestion at https://wiki.archlinux.org/index.php/Firefox#Hardware_video_acceleration were followed 
### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure firefox as suggested by the arch wiki
2. MOZ_LOG="PlatformDecoderModule:5" firefox  > log.txt 2>&1
3. Open a video on youtube

### Expected behavior
No frames are dropped

### Additional context
[log.txt](https://github.com/NixOS/nixpkgs/files/7953996/log.txt)


### Notify maintainers
@mweinelt @primeos  
### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.2, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/store/77y898gmsx12v68zng6r00qrpxxq8fqj-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157061
