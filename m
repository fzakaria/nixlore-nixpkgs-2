From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Sat, 25 Dec 2021 22:01:07 +0000
Message-ID: <94032.c1001075963@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-1001075963
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://user-images.githubusercontent.com/16374374/147394189-36d42d5d-a2f3-477e-84bc-dd052a9cf670.png

Seems to be working as expected for me. Nvidia GPU. Had to transcode my h264 videos to DNxHD -
```bash
ffmpeg -y -i A001_004_20211217.MOV -f mov -vcodec dnxhd -vf "scale=1920:1080,fps=30" -profile:v dnxhr_hq 004_dnxhd.MOV
```
I cant speak for performance as I'm remotely accessing my nix machine but it seems pretty good. Also, using gausian blur  effect to hide the video content so.. I can confirm thats working as well 😄

Hats off you two and the amazing work! @tfmoraes @davidak

Edit: another note, I was seeing online that AAC isnt supported for Linux so that might be why you weren't getting audio. Might need to transcode it.

> Also, the Linux port does not support AAC audio. You will need to separate that out into an independent AIFF or WAVE file in order to use it in Resolve.
https://forum.blackmagicdesign.com/viewtopic.php?f=21&t=78058
