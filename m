From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 10 Feb 2023 23:41:01 +0000
Message-ID: <211615.rc1103382665@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1103303016@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1103303016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1103382665
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,81 @@
> [...]
> +      substituteInPlace Makefile.am \
> +        --replace 'libppd_la_LIBADD = ' 'libppd_la_LIBADD = ''$(ZLIB_LIBS) ' \
> +        --replace 'libppd_la_CFLAGS = ' 'libppd_la_CFLAGS = ''$(ZLIB_CFLAGS) '
> +
> +      substituteInPlace configure.ac \
> +        --replace \
> +        'PKG_CHECK_MODULES([LIBCUPSFILTERS], [libcupsfilters])' \
> +        'PKG_CHECK_MODULES([LIBCUPSFILTERS], [libcupsfilters])''\nPKG_CHECK_MODULES([ZLIB], [zlib])'

I've converted them to patches now :slightly_smiling_face:
