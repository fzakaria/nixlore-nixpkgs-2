From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Fri, 24 Jan 2025 23:44:27 +0000
Message-ID: <176950.rc1929377620@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc1891686964@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc1891686964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1929377620
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -6,18 +6,54 @@ lib.makeOverridable (
> [...]
> +  varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITLAB_PRIVATE_";
>    useFetchGit = fetchSubmodules || leaveDotGit || deepClone || forceFetchGit || (sparseCheckout != []);
>    fetcher = if useFetchGit then fetchgit else fetchzip;
>  
> +  privateAttrs = lib.optionalAttrs private (
> +    lib.throwIfNot (protocol == "https")
> +    "private token login is only supported for https" {
> +      netrcPhase = ''

I have no strong argument, but would tend to keep username/password for git and API access. Using the same variables makes it easier to for example change for `forceFetchGit = true` without changing credentials and also makes the fetcher more similar to fetchFromGitHub. Even if the user name is technically unnecessary, maybe it can still be useful for example to print it in logs (I did not verify if this is actually possible).
