From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Wed, 01 Dec 2021 17:44:37 +0000
Message-ID: <141856.rc760432323@nixpkgs.nixlore.dev>
In-Reply-To: <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev> <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#discussion_r760432323
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,31 @@ rec {
> [...]
> +  */
> +  getLicenseFromSpdxId =
> +    let
> +      spdxLicenses = lib.mapAttrs (id: ls: assert lib.length ls == 1; builtins.head ls)
> +        (lib.groupBy (l: lib.toLower l.spdxId) (lib.filter (l: l ? spdxId) (lib.attrValues lib.licenses)));
> +    in licstr:
> +      spdxLicenses.${ lib.toLower licstr } or (
> +        lib.warn "No license matches the given SPDX ID: ${licstr}"

```suggestion
        lib.warn "getLicenseFromSpdxId: No license matches the given SPDX ID: ${licstr}"
```
