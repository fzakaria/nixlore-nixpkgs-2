From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Thu, 09 Dec 2021 08:52:00 +0000
Message-ID: <149684.rc765557519@nixpkgs.nixlore.dev>
In-Reply-To: <149684.rc765395918@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev> <149684.rc765395918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#discussion_r765557519
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21216,10 +21216,15 @@ with pkgs;
> [...]
>  
> -  mariadb = callPackage ../servers/sql/mariadb {
> +  inherit (callPackage ../servers/sql/mariadb {
>      inherit (darwin) cctools;
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
> -  };
> +  })
> +    mariadb_104

No idea which way we normally do this, tbh. Do versionOlder and versionAtLeast understand versions with _ in them?
