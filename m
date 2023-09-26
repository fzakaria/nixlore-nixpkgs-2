From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Tue, 26 Sep 2023 21:30:19 +0000
Message-ID: <250805.rc1337804114@nixpkgs.nixlore.dev>
In-Reply-To: <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.patch.7620b617e59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1337804114
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -613,7 +613,7 @@ rec {
>          correctLicenses = scheme: builtins.foldl'
>                  (acc: pkg: concatLicenses acc (lib.toList (pkg.meta.license or [])))
>                  []
> -                scheme.passthru.packages;
> +                scheme.passthru.requiredTeXPackages;

```suggestion
```
TODO: check if `recurseIntoAttrs` on `texlive.pkgs` (better yet `texlivePackages`) makes `find-tarballs.nix` work out of the box, in which case we can delete this line.
