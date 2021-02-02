From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Tue, 02 Feb 2021 09:16:39 +0000
Message-ID: <111330.c771489917@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#issuecomment-771489917
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam: I'm not really familiar with how their runtime works, but if I look at what it currently installs:
```
$ (cd ~/.local/share/Steam/ && find -name '*libav*')
./ubuntu12_32/libavcodec.so.57
./ubuntu12_32/libavformat.so.57
./ubuntu12_32/libavresample.so.3
./ubuntu12_32/libavutil.so.55
./steamapps/common/**
```
the versions look like `ffmpeg_3` and not `ffmpeg_4`:
```
$ (cd $(nix-build -QA ffmpeg_3.out)/lib && ls *.so.{?,??}) | cat
libavcodec.so.57
libavdevice.so.57
libavfilter.so.6
libavformat.so.57
libavresample.so.3
libavutil.so.55
libpostproc.so.54
libswresample.so.2
libswscale.so.4
```

EDIT: still, `libav.out` (libav 11) doesn't really match the SONAME list either, so... maybe I'm missing some point or this had been broken anyway.
```
$ (cd $(nix-build -QA libav.out)/lib && ls *.so.{?,??}) | cat
libavcodec.so.56
libavdevice.so.55
libavfilter.so.5
libavformat.so.56
libavresample.so.2
libavutil.so.54
libswscale.so.3
```
(`libav_12` seems to match)
