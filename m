From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keycloak: 15.1.0 -> 16.1.0 + module improvements
Date: Mon, 10 Jan 2022 16:43:09 +0000
Message-ID: <154193.rc781362647@nixpkgs.nixlore.dev>
In-Reply-To: <154193.patch.97a0cf62f098@nixpkgs.nixlore.dev>
References: <154193@nixpkgs.nixlore.dev> <154193.patch.97a0cf62f098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154193#discussion_r781362647
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -503,57 +555,65 @@ in
> [...]
> -             starts from `state.path`. Only subattrsets that are JBoss
> -             paths, i.e. follows the `key=value` format, are recursed
> +          /* Recurses into the `nodeValue` attrset. Only subattrsets that
> +             are JBoss paths, i.e. follows the `key=value` format, are recursed
>               into - the rest are considered JBoss attributes / maps.
>            */
> -          recurse = state: node:
> +          recurse = path: nodeValue:

```suggestion
          recurse = nodePath: nodeValue:
```
Alternatively `nodeValue` -> `node`, but I'd prefer my suggestion.
