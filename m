From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Sat, 03 Sep 2022 17:37:22 +0000
Message-ID: <189217.c1236169793@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1236169793
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce this, but on my machine `libcuda` gets loaded transitively by `ffmpeg` which already has the opengl path patched in.

It does run into trouble finding `libnvidia-encode` however:
>    131713:	find library=libnvidia-encode.so.1 [0]; searching
>    131713:	 search path=/nix/store/nw3xfg5xsklpnnwkk08cyck829dlnpyv-glib-2.72.3/lib		(RUNPATH from file /nix/store/283k5cck45kxvird9bak5lxr2iqg9rpb-gstreamer-1.20.3/libexec/gstreamer-1.0/gst-plugin-scanner)

Output:

> 0:00:00.230404239 138521      0x17e9150 WARN                   nvenc gstnvenc.c:878:gst_nvenc_load_library: Could not open library libnvidia-encode.so.1, libnvidia-encode.so.1: cannot open shared object file: No such file or directory> Plugin Details:
>   Name                     nvcodec
>   Description              GStreamer NVCODEC plugin
>   Filename                 /nix/store/wv4shmzxa69gr1i9mfp91kmqdffznynj-gst-plugins-bad-1.20.3/lib/gstreamer-1.0/libgstnvcodec.so
>   Version                  1.20.3
>   License                  LGPL
>   Source module            gst-plugins-bad
>   Source release date      2022-06-15
>   Binary package           GStreamer Bad Plug-ins source release
>   Origin URL               Unknown package origin
> 
>   cudadownload: CUDA downloader
>   cudaupload: CUDA uploader
>   nvh264dec: NVDEC h264 Video Decoder
>   nvh264sldec: NVDEC H.264 Stateless Decoder
>   nvjpegdec: NVDEC jpeg Video Decoder
>   nvmpeg2videodec: NVDEC mpeg2video Video Decoder
>   nvmpeg4videodec: NVDEC mpeg4video Video Decoder
>   nvmpegvideodec: NVDEC mpegvideo Video Decoder
>
