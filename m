From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keycloak: 15.1.0 -> 16.1.0 + module improvements
Date: Mon, 10 Jan 2022 20:21:52 +0000
Message-ID: <154193.rc781521017@nixpkgs.nixlore.dev>
In-Reply-To: <154193.rc781400694@nixpkgs.nixlore.dev>
References: <154193@nixpkgs.nixlore.dev> <154193.rc781400694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154193#discussion_r781521017
X-GitHub-Login: abbradar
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

Actually the only place we use it currently is when HTTPS is enabled, which I don't consider that widespread -- I expect most people to use reverse proxies instead. Also, even when it's enabled, the only two sub-attrsets that use ordering are in root and `subsystem=elytron` subtrees.

Thinking that I copied this optimization from [modules library](https://github.com/NixOS/nixpkgs/blob/81cdd363b8b23dca69683141489c9eca7027e1c4/lib/modules.nix). Not sure how much it's still useful though.

I'm not sure what did you mean by keeping the style consistent, but I fixed several problems. Please review and point me at any leftover issues.
