From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Mon, 11 Mar 2024 19:02:05 +0000
Message-ID: <219942.rc1520286173@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1520286173
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  inherit (lib) concatStringsSep mapAttrsToList optionalString forEach;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "apache-druid";
> +  version = "25.0.0";
> +  src = fetchurl {
> +    url = "https://dlcdn.apache.org/druid/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}-bin.tar.gz";
> +    sha256 = "sha256-oG7vBq+hXNVkVWjr/bu2/e9x3X4PV9XDoDROT3gJMU0=";

```suggestion
    hash = "sha256-oG7vBq+hXNVkVWjr/bu2/e9x3X4PV9XDoDROT3gJMU0=";
```
