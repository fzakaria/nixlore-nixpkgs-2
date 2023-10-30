From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Mon, 30 Oct 2023 20:33:39 +0000
Message-ID: <224611.rc1376770342@nixpkgs.nixlore.dev>
In-Reply-To: <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1376770342
X-GitHub-Login: roberth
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

Was going to suggest that a single `cat` is sufficient and that it was originally for concatenation, but you could use  [concatText](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-concatText) instead.
