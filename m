From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Mon, 30 Oct 2023 20:55:08 +0000
Message-ID: <224611.rc1376790417@nixpkgs.nixlore.dev>
In-Reply-To: <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1376790417
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
> @@ -5,75 +5,123 @@ with lib;
> [...]
>      };
>  
>      serverProperties = mkOption {
>        description = lib.mdDoc ''
> -        Complete server.properties content. Other server.properties config
> -        options will be ignored if this option is used.
> +        Literal server.properties content. Will be appended to the config after
> +        {option}`services.apache-kafka.settings`

I think we should deprecate this, because it's a little risky when we're expecting to be able to read the final value from `settings`. It seems that the module would subtly break if `log.dirs` was set here instead of in `settings`.
