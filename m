From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD AMF(AMD Media Framework)
Date: Mon, 01 Apr 2024 20:02:14 +0000
Message-ID: <204502.c2030464794@nixpkgs.nixlore.dev>
In-Reply-To: <204502@nixpkgs.nixlore.dev>
References: <204502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204502#issuecomment-2030464794
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not soo familiar with this topic. If you can say me how to test, sure I can.

You could try testing FFmpeg with the following
```bash
# First you would need to build ffmpeg and enter a shell with this version
nix shell github:jopejoe1/nixpkgs/ffmpeg/amf#ffmpeg-full

# Then generate or find a test sample
ffmpeg -f lavfi -i testsrc2=s=1920x1080,format=yuv420p -vframes 64 sample.yuv

# Then test if encoding with amf work (the importend bit for testing is the `-c:v *_amf` the rest you could replace with you own files)
ffmpeg -s 1920x1080 -pix_fmt yuv420p -i sample.yuv -c:v h264_amf output.mp4
ffmpeg -s 1920x1080 -pix_fmt yuv420p -i sample.yuv -c:v hevc_amf output.mp4
ffmpeg -s 1920x1080 -pix_fmt yuv420p -i sample.yuv -c:v av1_amf output.mp4
```

Or you could try testing if it's detected in handbrake, for which you would first build it from the pr with `nix shell github:jopejoe1/nixpkgs/ffmpeg/amf#handbrake` and then could either test the GUI version with  `ghb` or the CLI version with HandbrakeCLI and check if you have AMF available in them.
