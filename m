From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: add dist-server build
Date: Sun, 07 Mar 2021 10:24:55 +0000
Message-ID: <115320.rc589007870@nixpkgs.nixlore.dev>
In-Reply-To: <115320.patch.a094d0e0e480@nixpkgs.nixlore.dev>
References: <115320@nixpkgs.nixlore.dev> <115320.patch.a094d0e0e480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115320#discussion_r589007870
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sccache/default.nix b/pkgs/development/tools/misc/sccache/default.nix
> @@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "1cfdwf00jgwsv0f72427asid1xr57s56jk5xj489dgppvgy7wdbj";
>  
> -  cargoBuildFlags = [ "--features=all" ];
> +  cargoBuildFlagsArray = [ "--features=dist-client dist-server" ];

Comma separated is how this is handled currently.

```suggestion
  cargoBuildFlags = [ "--features=dist-client,dist-server" ];
```
