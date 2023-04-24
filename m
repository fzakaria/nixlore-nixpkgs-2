From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Mon, 24 Apr 2023 05:25:00 +0000
Message-ID: <224611.rc1174787731@nixpkgs.nixlore.dev>
In-Reply-To: <224611.rc1174586577@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.rc1174586577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1174787731
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
> @@ -5,72 +5,124 @@ with lib;
> [...]
> +    (filterAttrs (_: v:  v != null) cfg.settings);
> +
> +  generator = (pkgs.formats.javaProperties {}).generate;
> +
> +  serverConfig =
>      if cfg.serverProperties != null then
> -      cfg.serverProperties
> +      pkgs.writeText "server.properties" cfg.serverProperties

Makes sense! Done, and `serverProperties` now defaults to the empty string instead of `null` for convenience here.
