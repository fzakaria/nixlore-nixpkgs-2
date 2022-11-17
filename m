From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dwarf-fortress: customisation improvements and updates
Date: Thu, 17 Nov 2022 00:17:17 +0000
Message-ID: <201568.rc1024633347@nixpkgs.nixlore.dev>
In-Reply-To: <201568.patch.cff44486bc58@nixpkgs.nixlore.dev>
References: <201568@nixpkgs.nixlore.dev> <201568.patch.cff44486bc58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201568#discussion_r1024633347
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -66,31 +109,21 @@ let
> [...]
>  
> +  # This is a separate environment because the config files to modify may come
> +  # from any of the paths in baseEnv.
>    env = buildEnv {
>      name = "dwarf-fortress-env-${dwarf-fortress.dfVersion}";
> -
> -    paths = fixup ++ themePkg ++ pkgs;
> -    pathsToLink = [ "/" "/hack" "/hack/scripts" ];

No need for `pathsToLink` here since everything is included. Specifying directories explicitly doesn't make a difference in the way that paths are set up in the user's DF_DIR.
