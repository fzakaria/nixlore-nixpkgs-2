From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Wed, 02 Nov 2022 20:01:20 +0000
Message-ID: <176950.rc1012244209@nixpkgs.nixlore.dev>
In-Reply-To: <176950.patch.2b5981c5c79b@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.patch.2b5981c5c79b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1012244209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,32 +1,62 @@
> [...]
>    slug = lib.concatStringsSep "/" ((lib.optional (group != null) group) ++ [ owner repo ]);
>    escapedSlug = lib.replaceStrings [ "." "/" ] [ "%2E" "%2F" ] slug;
>    escapedRev = lib.replaceStrings [ "+" "%" "/" ] [ "%2B" "%25" "%2F" ] rev;
> -  passthruAttrs = removeAttrs args [ "protocol" "domain" "owner" "group" "repo" "rev" ];
> +  passthruAttrs = removeAttrs args [ "protocol" "domain" "owner" "group" "repo" "rev" "forceFetchGit" "private" "varPrefix" ];
>  
> -  useFetchGit = deepClone || fetchSubmodules || leaveDotGit;
> +  varBase = "NIX${if varPrefix == null then "" else "_${varPrefix}"}_GITLAB_PRIVATE_";

```suggestion
  varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITLAB_PRIVATE_";
```
