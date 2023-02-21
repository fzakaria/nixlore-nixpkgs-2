From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.6 -> 2022-05-26
Date: Tue, 21 Feb 2023 15:55:39 +0000
Message-ID: <217345.rc1113260538@nixpkgs.nixlore.dev>
In-Reply-To: <217345.patch.9b63cf4b6ed9@nixpkgs.nixlore.dev>
References: <217345@nixpkgs.nixlore.dev> <217345.patch.9b63cf4b6ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217345#discussion_r1113260538
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -8,12 +8,12 @@
> [...]
> -  version = "1.6";
> +  version = "2022-05-26";
>  
>    # Note: do not use fetchpatch or fetchFromGitHub to keep this package available in __bootPackages
> -  src = fetchurl {
> -    url = "https://github.com/stedolan/jq/releases/download/jq-${version}/jq-${version}.tar.gz";
> -    sha256 = "sha256-XejI4pqqP7nMa0e7JymfJxNU67clFOOsytx9OLW7qnI=";
> +  src = builtins.fetchTarball {

We can't use `builtins.fetchTarball` because fetching then happens at eval time. This should work fine if it switches back to `fetchurl`.
