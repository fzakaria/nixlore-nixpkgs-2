From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Tue, 22 Aug 2023 18:37:21 +0000
Message-ID: <250805.rc1302042856@nixpkgs.nixlore.dev>
In-Reply-To: <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1302042856
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -502,8 +502,26 @@ let
> [...]
> +    }) attrs.__pkgs // attrs;
> +
> +  __buildEnv = import ./buildenv.nix {
> +    self = { inherit bin; __pkgs = tl; };
> +    ghostscript = ghostscript_headless;
> +    inherit lib buildEnv libfaketime makeFontsConf makeWrapper runCommand
> +      writeText bash perl coreutils gawk gnugrep gnused;
> +  };

I forgot that `buildEnv` is a *derivation* in Lua, Perl, etc. I presume because it splices correcly.
