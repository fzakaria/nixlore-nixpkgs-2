From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: make sparseCheckout a list of strings
Date: Sat, 12 Nov 2022 23:29:13 +0000
Message-ID: <200082.rc1020818278@nixpkgs.nixlore.dev>
In-Reply-To: <200082.patch.c95d7d5a8c30@nixpkgs.nixlore.dev>
References: <200082@nixpkgs.nixlore.dev> <200082.patch.c95d7d5a8c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200082#discussion_r1020818278
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -24,7 +24,7 @@ let
>    };
>    passthruAttrs = removeAttrs args [ "owner" "repo" "rev" "fetchSubmodules" "forceFetchGit" "private" "githubBase" "varPrefix" ];
>    varBase = "NIX${if varPrefix == null then "" else "_${varPrefix}"}_GITHUB_PRIVATE_";
> -  useFetchGit = fetchSubmodules || (leaveDotGit == true) || deepClone || forceFetchGit || (sparseCheckout != "");
> +  useFetchGit = fetchSubmodules || (leaveDotGit == true) || deepClone || forceFetchGit || (sparseCheckout != (if builtins.isString sparseCheckout then "" else []));

It'd be simpler to just do: 

```suggestion
  useFetchGit = fetchSubmodules || (leaveDotGit == true) || deepClone || forceFetchGit || !(sparseCheckout == [ ] || sparseCheckout == "");
```

We could also not even check for `""`, but I suppose someone might be explicitly overriding `sparseCheckout` to `""`, in which case it is useful.
