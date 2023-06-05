From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: wrap binaries to add correct PATH
Date: Mon, 05 Jun 2023 20:56:17 +0000
Message-ID: <216666.rc1218583099@nixpkgs.nixlore.dev>
In-Reply-To: <216666.patch.9b2b680c4f27@nixpkgs.nixlore.dev>
References: <216666@nixpkgs.nixlore.dev> <216666.patch.9b2b680c4f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216666#discussion_r1218583099
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -26,6 +27,7 @@ let
>        mv -v * "$out/"
>      '';
>    };
> +  dvips = texlive.combine { inherit (texlive) scheme-infraonly dvips; };

I don't think this is helpful. `dvi` files don't contain any embedded fonts. dvips looks up font files (and other external files) using kpathsea and embeds them into the `ps` output. But if you take dvips from such a minimal texlive installation, this font lookup will always fail! So you won't be able to convert any nonempty file (ok, there might be some edge cases using only specials that work, but these won't appear in the real world ever).

Of course using `texlive.combined.scheme-full` here is ridiculous, so I think it's better to not include dvips in the wrapper at all. Then the user can at least provide their own dvips program (with the neccessary fonts etc).
