From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 22 Mar 2024 16:41:39 +0000
Message-ID: <219942.rc1535874662@nixpkgs.nixlore.dev>
In-Reply-To: <219942.rc1139811562@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.rc1139811562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1535874662
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/druid/default.nix b/pkgs/applications/networking/cluster/druid/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, libJars ? [ ]
> +}:
> +with lib;
> +stdenv.mkDerivation rec {
> +  pname = "apache-druid";
> +  version = "0.22.1";
> +  src = fetchurl {
> +    url = "https://dlcdn.apache.org/druid/${version}/${pname}-${version}-bin.tar.gz";

This change has nothing to do with apache's mirror and CDN changes. Fetchurl can use a list of links to fetch files. See: https://github.com/NixOS/nixpkgs/blob/732cd2b4b8107fc8975318dba7e90e33c29ec11a/pkgs/build-support/fetchurl/mirrors.nix#L20

dlcdn.apache.org is the default mirror. Some older packages get removed from here. If you aren't using the mirror URL I suggested, nix will not fall back to using archive.apache.org when it fails to find the file in dlcdn.
