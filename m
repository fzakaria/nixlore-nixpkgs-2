From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use ffmpeg-headless where applicable.
Date: Mon, 07 Nov 2022 14:11:54 +0000
Message-ID: <197304.c1305675629@nixpkgs.nixlore.dev>
In-Reply-To: <197304@nixpkgs.nixlore.dev>
References: <197304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197304#issuecomment-1305675629
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we know that eg cyanrip is not broken after this?

* I've manually tested `cyanrip`, `unpaper`, `navidrome`, and `ffmpegthumbnailer`.
* `openjfx*` only uses `libavcodec`, which isn't changed in the headless variant.
* I've tested `gst-libav` via `unoconv` -> `libreoffice` -> `gst-libav`.
    - Looking at the `gst-libav` source code shows that it only uses ffmpeg for some codecs and (de)muxers, nothing that would be really affected by the switch to headless.

I would test everything else more thoroughly, but my computer doesn't really have the chops to rebuild 5000+ packages.
