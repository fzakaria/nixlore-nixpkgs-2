From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 17 Dec 2022 22:16:43 +0000
Message-ID: <206179.rc1051490568@nixpkgs.nixlore.dev>
In-Reply-To: <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1051490568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -285,9 +265,15 @@ in
> [...]
> -        type = with types; submodule {
> +        type = types.submodule {
>            freeformType = format.type;
>            options = {
> +            APP_NAME = mkOption {
> +              type = types.str;
> +              default = "gitea: Gitea Service";
> +              description = lib.mdDoc "Application name.";

```suggestion
              description = lib.mdDoc "Application title shown on the front page.";
```
