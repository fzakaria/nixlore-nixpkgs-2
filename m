From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Wed, 25 Jan 2023 20:06:52 +0000
Message-ID: <211615.rc1087117726@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1083344607@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1083344607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1087117726
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libcupsfilters.nix b/pkgs/misc/cups/libcupsfilters.nix
> @@ -0,0 +1,108 @@
> [...]
> +    ghostscript
> +    mupdf # used for mutool
> +  ] ++ lib.optionals withAvahi [ avahi ];
> +
> +  configureFlags = [
> +    "--with-mutool-path=${mupdf}/bin/mutool"
> +    "--with-gs-path=${ghostscript}/bin/gs"
> +    "--with-ippfind-path=${cups}/bin/ippfind"

I'm not sufficiently proficient in Nix yet to comment on this. I've checked that `mupdf` and `lib.getBin mupdf` result in the same output paths (and similarly for `ghostscript` and `cups`). If it's considered best practice to use `lib.getBin` here I'm happy to change this, but I couldn't really find anything.
