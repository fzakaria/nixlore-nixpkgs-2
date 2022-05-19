From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 03:29:04 +0000
Message-ID: <161098.rc876563069@nixpkgs.nixlore.dev>
In-Reply-To: <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876563069
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -86,12 +89,41 @@ let
> [...]
> -  showLicense = license: toString (map (l: l.shortName or "unknown") (lib.lists.toList license));
> +  hasSourceProvenance = attrs:
> +    attrs ? meta.sourceProvenance;
> +
> +  isNonSource = sourceTypes: lib.lists.any (t: !t.isSource or true) sourceTypes;
> +
> +  hasNonSourceProvenance = attrs:
> +    hasSourceProvenance attrs &&

```suggestion
    (attrs ? meta.sourceProvenance) &&
```

The name `hasSourceProvenance` is sort of ambiguous: "has `meta.sourceProvenance`" vs "has source-code provenance".

Since `hasSourceProvenance` is used in only one place, why not just inline it?
