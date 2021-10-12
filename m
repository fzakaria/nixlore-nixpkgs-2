From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Tue, 12 Oct 2021 16:08:31 +0000
Message-ID: <141221.rc727290849@nixpkgs.nixlore.dev>
In-Reply-To: <141221.r777590620@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev> <141221.r777590620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r727290849
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,33 @@ rec {
> [...]
> +     TODO: support expression syntax (OR, AND, etc)
> +  */
> +  getLicenseFromSpdxId = licstr:
> +    if licstr == "UNLICENSED" then
> +      lib.licenses.unfree
> +    else
> +      lib.findFirst
> +        (l: l ? spdxId && l.spdxId == licstr)

This function is fairly inefficient, because it needs to linearly search through a list for every call. What we can do instead is create an attribute set that maps `spdxId`'s to their licenses and use that to look it up. This can be done with something like

```nix
{
  getLicenseFromSpdxId =
    let
      spdxLicenses = lib.mapAttrs (id: ls: assert lib.length ls == 1; lib.head ls)
        (lib.groupBy (l: l.spdxId) (lib.filter (l: l ? spdxId) (lib.attrValues lib.licenses)));
    in licstr:
      ... spdxLicenses.${licstr} or { shortName = licstr; };
}
