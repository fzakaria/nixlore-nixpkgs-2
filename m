From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 21:58:57 +0000
Message-ID: <211615.rc1083085772@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082833086@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082833086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083085772
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,71 @@
> [...]
> +    mupdf.bin
> +    libcupsfilters
> +    zlib
> +  ];
> +
> +  # Fix missing includes on darwin
> +  prePatch = lib.strings.optionalString (stdenv.hostPlatform.libc != "glibc")
> +    ''

> Darwin is usually detected with stdenv.isDarwin.

I wasn't quite sure in this case because the issue is that upstream relies on GNU-isms in the standard library, so it could technically also occur with other systems not based glibc. But obviously, the only tested non-glibc system is Darwin. So perhaps this level of detail isn't necessary?

> Have you considered using a patch to make this easier to update for a new release?

Yeah, I guess that would be the better option, the substituteInPlace are a bit hacky :slightly_smiling_face:
