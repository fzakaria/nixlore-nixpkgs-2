From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Sat, 16 Oct 2021 01:36:08 +0000
Message-ID: <141221.rc730191569@nixpkgs.nixlore.dev>
In-Reply-To: <141221.rc729930253@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev> <141221.rc729930253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r730191569
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,33 @@ rec {
> [...]
> +    in licstr:
> +      spdxLicenses.${licstr}
> +      or (let
> +        matchPlus = builtins.match "(.*[^+])\\+" licstr;
> +        licstrNoPlus = builtins.head matchPlus;
> +      in
> +        if matchPlus != null && builtins.hasAttr licstrNoPlus spdxLicenses
> +        then spdxLicenses.${licstrNoPlus}

Why close it? I just meant that we shouldn't do the `+` special handling
