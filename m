From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sat, 21 Jan 2023 22:47:56 +0000
Message-ID: <211615.rc1083344607@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083344607
X-GitHub-Login: ckiee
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

Maybe `lib.getBin` on these? libppd too.
