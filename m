From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Wed, 10 Jul 2024 17:47:00 +0000
Message-ID: <219942.rc1672722246@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1672722246
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +let
> +  inherit (lib) concatStringsSep mapAttrsToList optionalString forEach;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "apache-druid";
> +  version = "29.0.0";
> +  src = fetchurl {
> +    url = "mirror://apache/druid/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}-bin.tar.gz";

```suggestion
    url = "mirror://apache/druid/${finalAttrs.version}/apache-druid-${finalAttrs.version}-bin.tar.gz";
```

`finalAttrs.pname` in src urls is an antipattern
