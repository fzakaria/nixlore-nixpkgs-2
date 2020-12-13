From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 20.4.1 -> 20.5.0
Date: Sun, 13 Dec 2020 16:08:44 +0000
Message-ID: <106708.c744030023@nixpkgs.nixlore.dev>
In-Reply-To: <106708@nixpkgs.nixlore.dev>
References: <106708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106708#issuecomment-744030023
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QSV video transcoding with ffmpeg built with this version of intel-media-sdk fails on my local machine.

Command:
```
nix-build -A ffmpeg-full
LIBVA_DRIVER_NAME=iHD result/bin/ffmpeg -hwaccel qsv -c:v h264_qsv -i test.mp4 -c:v mpeg2_qsv -c:a copy out.ts
```

Result:
```
[mpeg2_qsv @ 0x19a0340] Error during encoding: device failed (-17)
Video encoding failed
Conversion failed!
```

I also ran the same command using ffmpeg from the unstable channel (intel-media-sdk 20.4.1) and I didn't encounter such problems.
