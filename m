From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 22:03:21 +0000
Message-ID: <211615.rc1083088212@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082833086@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082833086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083088212
X-GitHub-Login: ckiee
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

> So perhaps this level of detail isn't necessary?

I think it's good: `pkgsMusl.libppd` seems to eval. (can try building if needed)
