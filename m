From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Fri, 15 Oct 2021 16:29:02 +0000
Message-ID: <141221.rc729964776@nixpkgs.nixlore.dev>
In-Reply-To: <141221.rc729930253@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev> <141221.rc729930253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r729964776
X-GitHub-Login: ShamrockLee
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

`+` is a standard operator in SPDX which means "or later" for non-GPL licenses, so I choose the license without `+` as a fallback.

There would be a better way to do that if we find a way to process the `AND`, `OR`, and `WITH` operators (which may require `meta.license` to support corresponding representations.)

https://spdx.github.io/spdx-spec/using-SPDX-short-identifiers-in-source-files/#e3-representing-single-license
