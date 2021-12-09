From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Thu, 09 Dec 2021 17:01:58 +0000
Message-ID: <149684.rc765985158@nixpkgs.nixlore.dev>
In-Reply-To: <149684.patch.65dfe147b762@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev> <149684.patch.65dfe147b762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#discussion_r765985158
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -188,38 +195,54 @@ server = stdenv.mkDerivation (common // {
> [...]
> +  CXXFLAGS = lib.optionalString stdenv.hostPlatform.isi686 "-fpermissive";
>  });
> -in mariadb
> +in {
> +  mariadb_104 = mariadbPackage {
> +    # Supported until 18 June 2024
> +    version = "10.4.22";
> +    sha256 = "sha256:000ca1hdnj2jg051cjgdd2ralgwgh2p8nwb1x6b85202xdpc7ga4";

what's that hash format?
