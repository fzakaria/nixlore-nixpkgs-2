From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive: overrideTeXConfig/withPackages
Date: Sat, 07 Oct 2023 17:57:15 +0000
Message-ID: <250805.rc1349552631@nixpkgs.nixlore.dev>
In-Reply-To: <250805.rc1337804114@nixpkgs.nixlore.dev>
References: <250805@nixpkgs.nixlore.dev> <250805.rc1337804114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250805#discussion_r1349552631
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

To be clear: this should not be implemented here. Adding `recurseIntoAttrs` on `texlivePackages` would surface all TeX Live packages in search, thus requiring appropriate `meta.description` and warnings that the packages are for `withPackages`. And maybe there are less obtrusive ways to trick `find-tarballs.nix`.
