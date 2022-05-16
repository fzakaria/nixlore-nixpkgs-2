From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Mon, 16 May 2022 11:49:16 +0000
Message-ID: <161098.rc873631504@nixpkgs.nixlore.dev>
In-Reply-To: <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r873631504
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -86,12 +89,41 @@ let
>      allowInsecurePredicate attrs ||
>      builtins.getEnv "NIXPKGS_ALLOW_INSECURE" == "1";
>  
> -  showLicense = license: toString (map (l: l.shortName or "unknown") (lib.lists.toList license));
> +  hasSourceProvenance = attrs:
> +    attrs ? meta.sourceProvenance;
> +
> +  isNonSource = sourceTypes: lib.lists.any (t: !t.isSource or true) sourceTypes;

```suggestion
  isNonSource = sourceTypes: lib.lists.any (t: !t.isSource) sourceTypes;
```

The `or true` should be superfluous by our construction of fields of `lib.sourceTypes`.

Using `str` source types, this introduces a bug as `"binaryNativeCode".isSource or true` evaluates to `true`.
