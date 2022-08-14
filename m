From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imlib2: Add JPEGXL and Postscript support, make webp support optional
Date: Sun, 14 Aug 2022 11:24:38 +0000
Message-ID: <186492.c1214345037@nixpkgs.nixlore.dev>
In-Reply-To: <186492@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492#issuecomment-1214345037
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would that approach satisfy _your_ needs?

I can satisfy them with my local config. I just wanted to codify, that imlib2 can support these formats, so any result of this is fine with me.


I still don't understand the problem with the closure size though. If any other package pulls in `libjxl` or `libspectre` then the disk usage does not really increase. So if more packages provide support for the format, then it amortizes the cost of the disk-usage.

But I understand that sometimes people want to have an as minimal as possible system. What if we make use some `config` flags? For example in `zathura` it makes use of `config.zathura.useMupdf`. So, what if we make these flags default to `config.jxlSupport`. Then all other packages where this file format is optional, could then set their flag to this default as well , and the user can configure the system accordingly.

This is pretty much the same as gentoo USE-flags and I am sure this has been discussed before.
Then hydra could build all permutations of these handfull of flags and any breakage could still be noticed.
