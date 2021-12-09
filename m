From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Thu, 09 Dec 2021 17:01:48 +0000
Message-ID: <149684.rc765985000@nixpkgs.nixlore.dev>
In-Reply-To: <149684.patch.65dfe147b762@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev> <149684.patch.65dfe147b762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#discussion_r765985000
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -188,38 +195,54 @@ server = stdenv.mkDerivation (common // {
> [...]
>  
> -  CXXFLAGS = optionalString stdenv.hostPlatform.isi686 "-fpermissive";
> +  CXXFLAGS = lib.optionalString stdenv.hostPlatform.isi686 "-fpermissive";
>  });
> -in mariadb
> +in {
> +  mariadb_104 = mariadbPackage {
> +    # Supported until 18 June 2024

Use June 18, 2024, or just 2024-06-18 to make things simple.
