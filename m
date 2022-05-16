From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Mon, 16 May 2022 11:55:07 +0000
Message-ID: <161098.rc873636423@nixpkgs.nixlore.dev>
In-Reply-To: <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r873636423
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -86,12 +89,41 @@ let
> [...]
> +  # package has non-source provenance and is not explicitly allowed by the
> +  # `allowNonSourcePredicate` function.
> +  hasDeniedNonSourceProvenance = attrs:
> +    hasNonSourceProvenance attrs &&
> +    !allowNonSource &&
> +    !allowNonSourcePredicate attrs;
> +
> +  showLicenseOrSourceType = value: toString (map (v: v.shortName or "unknown") (lib.lists.toList value));

```suggestion
  showLicenseOrSourceType = value: toString (map (v: v.shortName or "unknown") (lib.lists.toList value));
```

Not too sure myself if we should make it `showShortName` already.. or if we should wait for the next `OrX` to be appended. :-)
