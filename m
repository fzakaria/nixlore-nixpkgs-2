From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Tue, 31 Oct 2023 08:42:43 +0000
Message-ID: <224611.rc1377230912@nixpkgs.nixlore.dev>
In-Reply-To: <224611.rc1376770342@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.rc1376770342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1377230912
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
> @@ -5,75 +5,123 @@ with lib;
> [...]
> +  serverConfig =
> +    pkgs.runCommandLocal "server.properties" {
> +      propertiesText = cfg.serverProperties;
> +      settings = generator "server.properties" stringlySettings;
> +      passAsFile = [ "propertiesText" ];
> +    } ''
> +      cat $settings > $out
> +      cat $propertiesTextPath >> $out

No longer relevant as I dropped support for joining anything to `settings` as requested.
