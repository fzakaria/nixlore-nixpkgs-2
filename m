From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Fri, 01 Apr 2022 00:42:33 +0000
Message-ID: <157061.c1085271226@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1085271226
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To echo justinkb: I have an Intel 11th-gen iGPU and have

> [Child _____: Main Thread]: D/PlatformDecoderModule FFMPEG: VA-API FFmpeg is disabled by platform

but also

> [RDD _____: MediaPDecoder #1]: D/PlatformDecoderModule FFMPEG: Initialising VA-API FFmpeg decoder
> [RDD _____: MediaPDecoder #1]: D/PlatformDecoderModule FFMPEG:   codec h264 : H.264 / AVC / MPEG-4 AVC / MPEG-4 part 10
> libva info: VA-API version 1.13.0
> libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
> [Child _____: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type
> [Child _____: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type
> [Child _____: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type
> libva info: Found init function __vaDriverInit_1_13
> libva info: va_openDriver() returns 0

that being an improvement over before the patch.

However, when observing `intel_gpu_top`, there is no video render usage from Firefox (compared with e.g. mpv).
