From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.21.1 -> 0.23.1
Date: Sun, 24 Oct 2021 15:32:16 +0000
Message-ID: <142297.rc735134959@nixpkgs.nixlore.dev>
In-Reply-To: <142297.patch.3da1deaa5330@nixpkgs.nixlore.dev>
References: <142297@nixpkgs.nixlore.dev> <142297.patch.3da1deaa5330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142297#discussion_r735134959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
> @@ -1,51 +1,30 @@
> [...]
>  
> -let
> -  version = "0.21.1";
> +let version = "0.23.1";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "meilisearch";
> +  inherit version;

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "meilisearch";
  version = "0.23.1";

```
