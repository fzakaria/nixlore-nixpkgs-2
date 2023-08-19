From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: add paperSize parameter for setting paper sizes
Date: Sat, 19 Aug 2023 22:09:00 +0000
Message-ID: <248768.rc1299273184@nixpkgs.nixlore.dev>
In-Reply-To: <248768.rc1299269527@nixpkgs.nixlore.dev>
References: <248768@nixpkgs.nixlore.dev> <248768.rc1299269527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248768#discussion_r1299273184
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -28,6 +28,29 @@ Since release 15.09 there is a new TeX Live packaging that lives entirely under
> [...]
> +
> +  ```nix
> +  texlive.combine {
> +    # inherit (texlive) whatever-you-want;
> +    paperSize = {
> +      "dvipdfmx" = "legal";
> +      "psutils" = "letter";
> +    };

Special-casing the `default`-attribute to also run `paper_all` is definitely possible. I can't really imagine a usecase for this, but it's probably more common than wanting to specify pairwise distinct paper sizes for all the programs (there can't be that many sizes, right?)
