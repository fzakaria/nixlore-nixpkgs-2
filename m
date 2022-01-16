From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keycloak: 15.1.0 -> 16.1.0 + module improvements
Date: Sun, 16 Jan 2022 08:42:00 +0000
Message-ID: <154193.rc785408101@nixpkgs.nixlore.dev>
In-Reply-To: <154193.rc781400694@nixpkgs.nixlore.dev>
References: <154193@nixpkgs.nixlore.dev> <154193.rc781400694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154193#discussion_r785408101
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

Let's indeed simplify the code. I have also incorporated your style suggestions.
