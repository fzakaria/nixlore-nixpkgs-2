From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Fri, 25 Aug 2023 20:46:13 +0000
Message-ID: <251434.rc1306135083@nixpkgs.nixlore.dev>
In-Reply-To: <251434.patch.0d615e5bcd35@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.patch.0d615e5bcd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306135083
X-GitHub-Login: apfelkuchen6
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

Are there any fundamental problems with just adding format containers that are built with all the hyphenation patterns (and leave an escape hatch that drops the containers and runs fmtutil if someone wants to add their own custom hyphenation patterns)?
