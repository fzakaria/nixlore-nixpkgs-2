From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Wed, 10 Nov 2021 18:13:00 +0000
Message-ID: <141856.rc746860800@nixpkgs.nixlore.dev>
In-Reply-To: <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev> <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#discussion_r746860800
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,27 @@ rec {
> [...]
> +       => true
> +       lib.getLicenseFromSpdxId "MY LICENSE"
> +       => { shortName = "MY LICENSE"; }
> +  */
> +  getLicenseFromSpdxId =
> +    let
> +      spdxLicenses = lib.mapAttrs (id: ls: assert lib.length ls == 1; builtins.head ls)
> +        (lib.groupBy (l: lib.toLower l.spdxId) (lib.filter (l: l ? spdxId) (lib.attrValues lib.licenses)));

isn't this way less efficient than the old solution but more or less equivalent?
