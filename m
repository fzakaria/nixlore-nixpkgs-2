From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 17:03:37 +0000
Message-ID: <211615.rc1082833750@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.a8739a127360@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.a8739a127360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1082833750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +      substituteInPlace Makefile.am \
> +        --replace \
> +        'libppd_la_LIBADD = ' \
> +        'libppd_la_LIBADD = ''$(ZLIB_LIBS) ' \
> +        --replace \
> +        'libppd_la_CFLAGS = ' \
> +        'libppd_la_CFLAGS = ''$(ZLIB_CFLAGS) '

```suggestion
        --replace 'libppd_la_LIBADD = ' 'libppd_la_LIBADD = ''$(ZLIB_LIBS) ' \
        --replace 'libppd_la_CFLAGS = ' 'libppd_la_CFLAGS = ''$(ZLIB_CFLAGS) '
```
normally we would write this like this
