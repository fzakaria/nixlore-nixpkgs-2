From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Tue, 09 Mar 2021 00:59:47 +0000
Message-ID: <115121.rc589861039@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc589734807@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc589734807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r589861039
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/harvid/default.nix b/pkgs/tools/video/harvid/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "0l1plfsfh2ixhlzg3hqqvjj42z7g422718a9kgbh7b4p882n71x7";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ ffmpeg libjpeg libpng ];
> +
> +  makeFlags = [ "DESTDIR=$(out)" ''libdir="/lib"'' ];

This is another case where I wrote it this way originally, but `nixfmt` changed it *to* this.

You mention that it doesn't really matter what nixfmt thinks, but from my understanding the whole point of using a tool with some sort of standard formatting like that is so that we don't have to waste time bike-shedding over styling like we have here and [here](https://github.com/NixOS/nixpkgs/pull/115121#discussion_r589720640).

It seems that I was mistaken in assuming that `nixfmt` (a package in this repository) was some sort of standard tool in the same way that rustfmt is to rust. That said, you seem to have some auto-formatting check or a specific styling in mind. Can you point me to a tool you're using or a document I can refer to so that we can avoid the back and forth on formatting nits?
