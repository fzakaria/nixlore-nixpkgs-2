From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.combine: expose licensing information of combined packages [v2]
Date: Sat, 01 Jul 2023 09:19:42 +0000
Message-ID: <238739.rc1248724531@nixpkgs.nixlore.dev>
In-Reply-To: <238739.patch.43ac27ebae70@nixpkgs.nixlore.dev>
References: <238739@nixpkgs.nixlore.dev> <238739.patch.43ac27ebae70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238739#discussion_r1248724531
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -321,4 +321,46 @@
> [...]
> +        correctLicenses = scheme: builtins.foldl'
> +                (acc: pkg: concatLicenses acc (lib.toList (pkg.meta.license or [])))
> +                []
> +                scheme.passthru.packages;
> +        leq = (a: b: a.fullName <= b.fullName);
> +        hasLicenseMismatch = scheme:
> +          (lib.isDerivation scheme) &&
> +          (lib.sort leq (savedLicenses scheme) != lib.sort leq (correctLicenses scheme));

```suggestion
          (lib.sort leq (savedLicenses scheme) != correctLicenses scheme);
```
Let's assert that the list is ordered.
