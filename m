From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] keycloak: add support for plugins
Date: Mon, 13 Dec 2021 15:41:46 +0000
Message-ID: <140406.rc767875654@nixpkgs.nixlore.dev>
In-Reply-To: <140406.patch.d6f50a5c8ec3@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev> <140406.patch.d6f50a5c8ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406#discussion_r767875654
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -674,8 +682,20 @@ in
>  
>                    umask u=rwx,g=,o=
>  
> +                  install -o keycloak -g keycloak -d "/run/keycloak/deployments"
> +

```suggestion
```
This shouldn't be needed, since the `deployments` directory is already added to `RuntimeDirectories`.
