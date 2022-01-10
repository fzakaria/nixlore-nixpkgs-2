From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keycloak: 15.1.0 -> 16.1.0 + module improvements
Date: Mon, 10 Jan 2022 17:29:26 +0000
Message-ID: <154193.rc781400694@nixpkgs.nixlore.dev>
In-Reply-To: <154193.patch.97a0cf62f098@nixpkgs.nixlore.dev>
References: <154193@nixpkgs.nixlore.dev> <154193.patch.97a0cf62f098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154193#discussion_r781400694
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

```suggestion
              getPriority = name:
                let
                  value = children.${name};
                in
                  if value._type or "" == "order" then value.priority else 1000;
              orderedSubPaths = sort (a: b: getPriority a < getPriority b) subPaths;
```
Since we're practically always going to have ordered paths in the config, let's simplify this. Also, give it a meaningful name and keep the style consistent with the rest of the module.
