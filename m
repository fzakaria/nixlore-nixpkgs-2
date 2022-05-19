From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 05:37:11 +0000
Message-ID: <161098.rc876618466@nixpkgs.nixlore.dev>
In-Reply-To: <161098.patch.0b3beebff717@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.patch.0b3beebff717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876618466
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -215,3 +215,31 @@ Unfree package that cannot be redistributed. You can build it yourself, but you
> [...]
>  
>  This package supplies unfree, redistributable firmware. This is a separate value from `unfree-redistributable` because not everybody cares whether firmware is free.
> +
> +## Source provenance {#sec-meta-sourceProvenance}
> +
> +The value of a package's `meta.sourceProvenance` attribute specifies the provenance of the package's derivation outputs.
> +
> +If a package contains elements that are not built from the original source by a nixpkgs derivation, the `meta.sourceProvenance` attribute should contain a value from `lib.sourceTypes` defined in [`nixpkgs/lib/source-types.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/source-types.nix).

```suggestion
If a package contains elements that are not built from the original source by a nixpkgs derivation, the `meta.sourceProvenance` attribute should contain a list of values from `lib.sourceTypes` defined in [`nixpkgs/lib/source-types.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/source-types.nix).
```
