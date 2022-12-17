From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 17 Dec 2022 22:10:29 +0000
Message-ID: <206179.rc1051490060@nixpkgs.nixlore.dev>
In-Reply-To: <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1051490060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -607,15 +636,20 @@ in
> [...]
> +      gitea = {};
> +    };
>  
>      warnings =
>        optional (cfg.database.password != "") "config.services.gitea.database.password will be stored as plaintext in the Nix store. Use database.passwordFile instead." ++
> +      optional cfg.enableUnixSocket ''
> +        services.gitea.`enableUnixSocket` is deprecated, please use services.gitea.`settings.PROTOCOL = "http+unix";`.
> +      '' ++

```suggestion
      optional cfg.enableUnixSocket "services.gitea.enableUnixSocket is deprecated, please use services.gitea.settings.PROTOCOL = \"http+unix\";." ++
```
