From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgithub: allow private repos to use fetchgit
Date: Thu, 11 Nov 2021 16:28:57 +0000
Message-ID: <138809.rc747645828@nixpkgs.nixlore.dev>
In-Reply-To: <138809.rc741183931@nixpkgs.nixlore.dev>
References: <138809@nixpkgs.nixlore.dev> <138809.rc741183931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138809#discussion_r747645828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -2,15 +2,15 @@
> [...]
> -, deepClone ? false, private ? false
> +, deepClone ? false, private ? false, forceFetchGit ? false
>  , githubBase ? "github.com", varPrefix ? null
>  , ... # For hash agility
>  }@args:
>  let
>    baseUrl = "https://${githubBase}/${owner}/${repo}";
>    passthruAttrs = removeAttrs args [ "owner" "repo" "rev" "fetchSubmodules" "private" "githubBase" "varPrefix" ];

Thanks! I created #145511 to fix that.
