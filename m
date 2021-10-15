From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Fri, 15 Oct 2021 15:40:54 +0000
Message-ID: <141221.rc729930253@nixpkgs.nixlore.dev>
In-Reply-To: <141221@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r729930253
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

Is having extra `+`'s a standard way of specifying spdx licenses? If not we shouldn't implement it, that could become confusing.
