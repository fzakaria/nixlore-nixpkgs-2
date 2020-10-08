From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pm2: init at 4.5.0
Date: Thu, 08 Oct 2020 01:47:20 +0000
Message-ID: <99992.rc501403057@nixpkgs.nixlore.dev>
In-Reply-To: <99992@nixpkgs.nixlore.dev>
References: <99992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99992#discussion_r501403057
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -372,37 +372,8 @@ let
> [...]
> -      })
> -      else if builtins.isFunction ff then {
> -        overrideNodeAttrs = newArgs: makeOverridableNodePackage f (overrideWith newArgs);
> -        __functor = self: ff;
> -      }
> -      else ff;
> -
> -

I'm not sure what's up with `makeOverridableNodePackage`. This was deleted by `generate.sh`, but I'm not sure if it should have been. It was implemented very recently.

@jtojnar is this deletion ok? Should `generate.sh` be preserving this function?
