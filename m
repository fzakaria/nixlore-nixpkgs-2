From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.6 -> 2022-05-26
Date: Tue, 21 Feb 2023 19:27:52 +0000
Message-ID: <217345.rc1113484605@nixpkgs.nixlore.dev>
In-Reply-To: <217345.rc1113260538@nixpkgs.nixlore.dev>
References: <217345@nixpkgs.nixlore.dev> <217345.rc1113260538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217345#discussion_r1113484605
X-GitHub-Login: lf-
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

Right. fetchFromGitHub is a thin wrapper around fetchzip which i imagine isn't going to be acceptable per the comment above, however i may be wrong.
