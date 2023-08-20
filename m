From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: add paperSize parameter for setting paper sizes
Date: Sun, 20 Aug 2023 12:24:45 +0000
Message-ID: <248768.rc1299368487@nixpkgs.nixlore.dev>
In-Reply-To: <248768.rc1299269527@nixpkgs.nixlore.dev>
References: <248768@nixpkgs.nixlore.dev> <248768.rc1299269527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248768#discussion_r1299368487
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

Right. I was exposing the tlmgr API to the letter, but tlmgr can be run twice and `combine` cannot. I think `default` is very unambiguous and I can't think of anything better (`all` is ambiguous, `_default` is a bit ugly).

I agree that this is a fairly abstract concern – even Debian only offers a4/letter I think. Hence the `paperSize = "letter"` version.

(xdvi has tons of sizes for some reason! most of the others are just a4/letter.)
