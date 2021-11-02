From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgithub: allow private repos to use fetchgit
Date: Tue, 02 Nov 2021 15:18:28 +0000
Message-ID: <138809.rc741183931@nixpkgs.nixlore.dev>
In-Reply-To: <138809.patch.00dc3dcf8bfb@nixpkgs.nixlore.dev>
References: <138809@nixpkgs.nixlore.dev> <138809.patch.00dc3dcf8bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138809#discussion_r741183931
X-GitHub-Login: collares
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

Seems like `"forceFetchGit"`should be added to this list, because I currently get this with `forceFetchGit = true`:

```
error: anonymous function at /nix/store/81gc6d30wsc6a320vhpbdiw8ml2x2fcs-source/pkgs/build-support/fetchgit/default.nix:15:1 called with unexpected argument 'forceFetchGit'

       at /nix/store/81gc6d30wsc6a320vhpbdiw8ml2x2fcs-source/pkgs/build-support/fetchgithub/default.nix:39:1:

           38|
           39| fetcher fetcherArgs // { meta.homepage = baseUrl; inherit rev; }
             | ^
(use '--show-trace' to show detailed location information)
```
