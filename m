From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Wed, 10 Nov 2021 21:23:06 +0000
Message-ID: <141856.rc746995488@nixpkgs.nixlore.dev>
In-Reply-To: <141856.rc746860800@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev> <141856.rc746860800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#discussion_r746995488
X-GitHub-Login: ShamrockLee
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

BTW, how do we benchmark them?
