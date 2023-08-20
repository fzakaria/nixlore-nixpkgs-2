From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: add paperSize parameter for setting paper sizes
Date: Sun, 20 Aug 2023 17:49:02 +0000
Message-ID: <248768.rc1299413949@nixpkgs.nixlore.dev>
In-Reply-To: <248768.rc1299269527@nixpkgs.nixlore.dev>
References: <248768@nixpkgs.nixlore.dev> <248768.rc1299269527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248768#discussion_r1299413949
X-GitHub-Login: xworld21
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

Conclusion for today: `paper_all` returns an error when some of the packages are not installed, even though everything goes well. We should not ignore errors as they could represent actual failures, so we have to list the relevant packages by hand and configure only the ones that are installed.

I say, let's focus on `texlive.buildEnv` and come back to this later.
