From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: limit impurity by secrets
Date: Fri, 07 Jul 2023 04:46:36 +0000
Message-ID: <241562.rc1255241117@nixpkgs.nixlore.dev>
In-Reply-To: <241562.patch.6b828c81171a@nixpkgs.nixlore.dev>
References: <241562@nixpkgs.nixlore.dev> <241562.patch.6b828c81171a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241562#discussion_r1255241117
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -76,17 +100,20 @@ in
> [...]
> -      description = lib.mdDoc "Path to a secret JSON configuration file which is merged at runtime with the one generated from {option}`services.lemmy.settings`.";
> -    };
>    };
>  
>    config =
> +    let
> +      secretOptions = {
> +        "pictrsApiKeyFile" = { setting = [ "pictrs" "api_key" ]; path = cfg.pictrsApiKeyFile; };

Why do you add quote for "pictrsApiKeyFile"?
