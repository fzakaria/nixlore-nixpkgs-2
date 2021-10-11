From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Mon, 11 Oct 2021 13:17:59 +0000
Message-ID: <141221.rc726109917@nixpkgs.nixlore.dev>
In-Reply-To: <141221.rc726098114@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev> <141221.rc726098114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r726109917
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/default.nix
> @@ -16,11 +16,6 @@ let
>    };
>    getFunctorFn = fn: if builtins.typeOf fn == "set" then fn.__functor else fn;
>  
> -  # Map SPDX identifiers to license names
> -  spdxLicenses = lib.listToAttrs (lib.filter (pair: pair.name != null) (builtins.map (v: { name = if lib.hasAttr "spdxId" v then v.spdxId else null; value = v; }) (lib.attrValues lib.licenses)));
> -  # Get license by id falling back to input string
> -  getLicenseBySpdxId = spdxId: spdxLicenses.${spdxId} or spdxId;
> -

Sorry, but I'm not quite understand what you mean.

I thought that the new `lib.getLicenseFromSpdxId` can replace `getLicenseBySpdxId` here. (Both of them will be used to specify the `meta.license` attribute.)

Is it preferred to fall back to the input string instead of `{ shortName = inputString; }`?
