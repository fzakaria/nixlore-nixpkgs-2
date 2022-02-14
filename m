From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Mon, 14 Feb 2022 14:11:19 +0000
Message-ID: <157061.c1039131521@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1039131521
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Firefox 97 (despite what archwiki claims, maybe from how its packaged) needs the environment variable `MOZ_DISABLE_RDD_SANDBOX=1` and av1 to be disabled with an extension or the config `media.av1.enabled=false`
```
libva info: VA-API version 1.13.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_13
[RDD 237719: MediaPDecoder #2]: D/PlatformDecoderModule OpusDataDecoder[7f18ea45ca80] ::Decode: Opus decoder skipping 312 of 960 frames
[Child 237555: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7ff315aba740] ::HandleDecodedResult: sample[0,21000] (decoded[0,13500] no trimming needed
libva info: va_openDriver() returns 0
```

edit: according to https://bugzilla.mozilla.org/show_bug.cgi?id=1745225#c3 vaapi av1 decoding should be in Firefox 98.
