From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {id3lib,game-music-emu,mpd,a52dec,yabai,handbrake,cmus}: fix on aarch64-darwin
Date: Wed, 15 Sep 2021 22:14:07 +0000
Message-ID: <137942.c920423745@nixpkgs.nixlore.dev>
In-Reply-To: <137942@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942#issuecomment-920423745
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`handbrake` fails for me on macos 10.15:

```
builder for '/nix/store/bl50manhqg7nashcajkmkfdn4ifxrqqr-handbrake-1.4.1.drv' failed with exit code 2; last 10 log lines:
                     ^
  ../libhb/platform/macosx/vt_common.m:169:93: error: use of undeclared identifier 'kVTProfileLevel_HEVC_Main10_AutoLevel'; did you mean 'kVTProfileLevel_H264_Main_AutoLevel'?
              vt_h265_10bit_available = is_hardware_encoder_available(kCMVideoCodecType_HEVC, kVTProfileLevel_HEVC_Main10_AutoLevel);
                                                                                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                                                                                              kVTProfileLevel_H264_Main_AutoLevel
  /nix/store/avz81w2jaikr5hqs0q3n837h4ld67prf-apple-framework-VideoToolbox/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h:258:29: note: 'kVTProfileLevel_H264_Main_AutoLevel' declared here
  VT_EXPORT const CFStringRef kVTProfileLevel_H264_Main_AutoLevel API_AVAILABLE(macosx(10.9), ios(8.0), tvos(10.2));
                              ^
  1 warning and 1 error generated.
  make: *** [../libhb/module.rules:15: libhb/platform/macosx/vt_common.o] Error 1
```
