From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Sun, 18 Jun 2023 20:56:59 +0000
Message-ID: <238456.rc1233378416@nixpkgs.nixlore.dev>
In-Reply-To: <238456.rc1233370391@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev> <238456.rc1233370391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#discussion_r1233378416
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
> @@ -36,6 +36,35 @@ $a}
> [...]
> +        s/ ([^ ]+)/ "\1"/g
> +        # adjust naming as in nixpkgs, the full text of the licenses are available at https://www.ctan.org/license/${licenseName}
> +        s/"(cc-by(-sa)?-[1-4])"/"\10"/g
> +        s/"apache2"/"asl20"/g
> +        s/"artistic"/"artistic1"/g
> +        s/"bsd"/"bsd3"/g          # license text does not match exactly, but is pretty close
> +        s/"bsd4"/"bsdOriginal"/g
> +        s/"collection"//g         # used for the empty collection metapackages

Oh, I just looked at the license description and assumed that it was used for the collections in texlive. Good catch!
TeXLive's [LICENSE.TL](https://tug.org/texlive/LICENSE.TL) file says that to their knowledge, everything in texlive is free software. I'll go ahead and use "free" for this then
