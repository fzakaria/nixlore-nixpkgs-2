From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] gscan2pdf: disable a dubiously failing test
Date: Thu, 20 Apr 2023 13:03:04 +0000
Message-ID: <227220.c1516290482@nixpkgs.nixlore.dev>
In-Reply-To: <227220@nixpkgs.nixlore.dev>
References: <227220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227220#issuecomment-1516290482
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmpf, this doesn’t build, it seems to hang at
```
t/357_unpaper_rtl.t ........................... 2023/04/20 13:01:52 [image2 @ 0x4475c0] Encoder did not produce proper pts, making some up.
[image2 @ 0x4475c0] The specified filename '/build/KT2uRrYYUw/vdaKftX2QY.pnm' does not contain an image sequence pattern or a pattern is invalid.
[image2 @ 0x4475c0] Use a pattern such as %03d for an image sequence or use the -update option (with -frames:v 1 if needed) to write a single image.
[image2 @ 0x447880] The specified filename '/build/KT2uRrYYUw/uhmp6QvK3c.pnm' does not contain an image sequence pattern or a pattern is invalid.
[image2 @ 0x447880] Use a pattern such as %03d for an image sequence or use the -update option (with -frames:v 1 if needed) to write a single image.
convert: negative or zero image size `/build/KT2uRrYYUw/LkwJV2w_ns.pnm' @ error/resize.c/ResizeImage/3743.
*** unhandled exception in callback:
***   "convert" unexpectedly returned exit value 1 at t/357_unpaper_rtl.t line 63.
***  ignoring at /nix/store/pmmgphxa7bs1aqva0xs16wj8gsym12p3-perl5.36.0-Gtk3-0.038/lib/perl5/site_perl/5.36.0/Gtk3.pm line 572.
```
