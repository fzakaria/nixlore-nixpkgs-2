From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add build option for JPEG XL image format
Date: Thu, 23 Sep 2021 17:42:04 +0000
Message-ID: <139160.c926022495@nixpkgs.nixlore.dev>
In-Reply-To: <139160@nixpkgs.nixlore.dev>
References: <139160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139160#issuecomment-926022495
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen You're right, imagemagick6 is not compiled with support. Thank you for catching that.
But I can't fix it. I tried `--with-jxl=yes` instead of `--with-jxl`, I tried adding `--enable-static=no` and `--enable-shared` to the configure flags and I tried updating to the latest version 6.9.12-23, without success. I can see the flag in configure.ac: https://github.com/ImageMagick/ImageMagick6/blob/e0967eae28b4594f08c0a443ee53ac15390cff4a/configure.ac#L2324-L2335 but it doesn't seem to work.
I guess I'll just remove all my changes to imagemagick6. Do you agree?
