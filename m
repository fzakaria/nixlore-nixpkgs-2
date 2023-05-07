From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sun, 07 May 2023 18:49:33 +0000
Message-ID: <211615.rc1186898008@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1186898008
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libcupsfilters.nix b/pkgs/misc/cups/libcupsfilters.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  patches = [
> +    # Patch upstream syntax error when !HAVE_OPEN_MEMSTREAM (on darwin)
> +    ./libcupsfilters-syntax-error.patch
> +  ] ++ lib.optionals (stdenv.hostPlatform.libc != "glibc") [
> +    # execvpe is a GNU extension
> +    ./libcupsfilters-darwin-execvpe.patch
> +  ];

Patches tend to go higher, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
