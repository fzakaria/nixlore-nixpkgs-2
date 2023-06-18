From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Sun, 18 Jun 2023 19:45:30 +0000
Message-ID: <238456.rc1233367661@nixpkgs.nixlore.dev>
In-Reply-To: <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev> <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#discussion_r1233367661
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
> @@ -36,6 +36,35 @@ $a}
> [...]
> +  /^catalogue-license/{
> +        # wrap licenses in quotes
> +        s/ ([^ ]+)/ "\1"/g
> +        # adjust naming as in nixpkgs, the full text of the licenses are available at https://www.ctan.org/license/${licenseName}
> +        s/"(cc-by(-sa)?-[1-4])"/"\10"/g
> +        s/"apache2"/"asl20"/g
> +        s/"artistic"/"artistic1"/g
> +        s/"bsd"/"bsd3"/g          # license text does not match exactly, but is pretty close

Agree, this is 3-clause BSD, just with 'author' instead of 'copyright holder'.
