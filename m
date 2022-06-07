From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks: 3.8.0 -> 3.9.0
Date: Tue, 07 Jun 2022 18:02:31 +0000
Message-ID: <176375.rc891557388@nixpkgs.nixlore.dev>
In-Reply-To: <176375.patch.75a0709f6733@nixpkgs.nixlore.dev>
References: <176375@nixpkgs.nixlore.dev> <176375.patch.75a0709f6733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176375#discussion_r891557388
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -350,18 +358,17 @@ with prev;
> [...]
>      };
>  
>      # we unset the LUA_PATH since the hook erases the interpreter defaults (To fix)
> -    installCheckPhase = ''
> +    # tests is not run since they are not part of the tarball anymore
> +    preCheck = ''
>        unset LUA_PATH
> +      echo "$PWD"

Seems like a left over from a debugging session?
