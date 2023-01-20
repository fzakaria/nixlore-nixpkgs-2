From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 17:03:13 +0000
Message-ID: <211615.rc1082833086@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.a8739a127360@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.a8739a127360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1082833086
X-GitHub-Login: SuperSandro2000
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

```suggestion
  postPatch = lib.strings.optionalString (stdenv.hostPlatform.libc != "glibc") ''
```
Always change code in postPatch otherwise patches might not apply.

Darwin is usually detected with stdenv.isDarwin.

Have you considered using a patch to make this easier to update for a new release?
