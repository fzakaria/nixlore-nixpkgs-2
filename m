From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Fri, 25 Aug 2023 22:38:04 +0000
Message-ID: <251434.rc1306196420@nixpkgs.nixlore.dev>
In-Reply-To: <251434.rc1306135083@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.rc1306135083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306196420
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -202,5 +219,51 @@ let
> [...]
>        ln -s {"$texdoc"/doc,"$out"/share}/info
>      '';
> +
> +  # most packages can be used as build inputs by adding their path to TEXMFAUXTREES
> +  # exceptions are:
> +  # - format binaries, which must be provided by a combined build input
> +  # - hyphenation patterns, which cause formats to be rebuilt
> +  # - occasional packages that look up in TEXMFROOT or similar

> format containers that are built with all the hyphenation patterns

That could be an option, just force all hyphenation patterns in every scheme. If the size is small I don't see why not, surely adding more patterns has no other side effect.

I would still build the formats by calling `buildEnv` recursively, that way we are sure that they use the same configuration, including paper size.
