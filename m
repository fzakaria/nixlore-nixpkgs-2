From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 31 Oct 2023 19:04:54 +0000
Message-ID: <234651.rc1378053967@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1377931501@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1377931501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1378053967
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -102,8 +125,64 @@ rec {
> [...]
> +  applyToOverridable = modify: overridable:
> +    let
> +      r = modify overridable;
> +    in
> +    r // {
> +      ${if r ? override then "override" else null} = lib.copyFunctionArgs r.override (fdrv: applyToOverridable modify (r.override fdrv));
> +      ${if r ? overrideAttrs then "overrideAttrs" else null} = fdrv: applyToOverridable modify (r.overrideAttrs fdrv);
> +      ${if r ? overrideDerivation then "overrideDerivation" else null} = fdrv: applyToOverridable modify (r.overrideDerivation fdrv);

> `overrideDerivation` is not an attribute, instead it's a function, `lib.overrideDerivation`.

But [`<pkg>.overrideDerivation`](https://nixos.org/manual/nixpkgs/unstable/#sec-pkg-overrideDerivation) does exist. This attribute seems to be added by `makeOverridable`.
