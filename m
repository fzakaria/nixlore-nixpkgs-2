From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make `rev` optional for `fetchFromGit` if `useFetchGit` is set to true
Date: Mon, 22 Nov 2021 13:21:59 +0000
Message-ID: <146991.rc754272416@nixpkgs.nixlore.dev>
In-Reply-To: <146991.patch.91b85ff42984@nixpkgs.nixlore.dev>
References: <146991@nixpkgs.nixlore.dev> <146991.patch.91b85ff42984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146991#discussion_r754272416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -30,8 +30,10 @@ let
>    };
>    fetcherArgs = (if useFetchGit
>      then {
> -      inherit rev deepClone fetchSubmodules; url = "${baseUrl}.git";
> -    } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
> +      inherit deepClone fetchSubmodules; url = "${baseUrl}.git";
> +    } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }

```suggestion
    } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
```
