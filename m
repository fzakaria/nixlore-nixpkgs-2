From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: 1.6 -> 2022-05-26
Date: Tue, 21 Feb 2023 17:38:13 +0000
Message-ID: <217345.rc1113382857@nixpkgs.nixlore.dev>
In-Reply-To: <217345.rc1113260538@nixpkgs.nixlore.dev>
References: <217345@nixpkgs.nixlore.dev> <217345.rc1113260538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217345#discussion_r1113382857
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

The trouble is that the hash is then of the archive itself which is not guaranteed stable. that said, bazel seems to have Hyrum's law'd it onto github's priority list to keep them stable even though it's not guaranteed.
