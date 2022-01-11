From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keycloak: 15.1.0 -> 16.1.0 + module improvements
Date: Tue, 11 Jan 2022 10:00:01 +0000
Message-ID: <154193.rc781987311@nixpkgs.nixlore.dev>
In-Reply-To: <154193.rc781400694@nixpkgs.nixlore.dev>
References: <154193@nixpkgs.nixlore.dev> <154193.rc781400694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154193#discussion_r781987311
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -503,57 +555,65 @@ in
> [...]
> +                then subPaths
> +                else
> +                  let
> +                    getPriority = name:
> +                      let value = children.${name};
> +                      in if value._type or "" == "order" then value.priority else 1000;
> +                    compare = a: b: getPriority a < getPriority b;
> +                  in sort compare subPaths;

I wouldn't expect most people to bother setting up a reverse proxy when it works just fine without it, but maybe that's an incorrect assumption :shrug: I still don't think the optimization is worth the complexity, though.

By keeping the style consistent, I meant that both the first `if` in `subPaths'` and the `let` in `getPriority` had a different indentation and linebreak style to them than what's used in the rest of the module. I also move out `getPriority` to the outer `let` and inline `compare` to reduce the level of nesting.

On a related note, I was also thinking about making the module use nginx, since that would simplify things a bit and add support for ACME. Since all of this will change when Keycloak switches away from JBoss, that's probably a good point at which to restructure this.
