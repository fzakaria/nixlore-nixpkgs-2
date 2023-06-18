From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Sun, 18 Jun 2023 19:42:33 +0000
Message-ID: <238456.rc1233367357@nixpkgs.nixlore.dev>
In-Reply-To: <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev> <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#discussion_r1233367357
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
> @@ -36,6 +36,35 @@ $a}
> [...]
>  
> +  /^catalogue-license/{
> +        # wrap licenses in quotes
> +        s/ ([^ ]+)/ "\1"/g
> +        # adjust naming as in nixpkgs, the full text of the licenses are available at https://www.ctan.org/license/${licenseName}
> +        s/"(cc-by(-sa)?-[1-4])"/"\10"/g
> +        s/"apache2"/"asl20"/g
> +        s/"artistic"/"artistic1"/g

This seems to be "Artistic License 1.0 w/clause 8" which is just slightly different https://spdx.org/licenses/Artistic-1.0-cl8.html
