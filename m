From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Fri, 25 Nov 2022 12:15:49 +0000
Message-ID: <176950.rc1032398750@nixpkgs.nixlore.dev>
In-Reply-To: <176950.rc1031924066@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.rc1031924066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1032398750
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,32 +1,62 @@
> [...]
>    escapedSlug = lib.replaceStrings [ "." "/" ] [ "%2E" "%2F" ] slug;
>    escapedRev = lib.replaceStrings [ "+" "%" "/" ] [ "%2B" "%25" "%2F" ] rev;
> -  passthruAttrs = removeAttrs args [ "protocol" "domain" "owner" "group" "repo" "rev" "fetchSubmodules" "leaveDotGit" "deepClone" ];
> +  passthruAttrs = removeAttrs args [ "protocol" "domain" "owner" "group" "repo" "rev" "fetchSubmodules" "forceFetchGit" "private" "varPrefix" "leaveDotGit" "deepClone" ];
>  
> -  useFetchGit = deepClone || fetchSubmodules || leaveDotGit;
> +  varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITLAB_PRIVATE_";
> +  useFetchGit = fetchSubmodules || leaveDotGit || deepClone || forceFetchGit || !(sparseCheckout == [] || sparseCheckout == "");

Removed.
