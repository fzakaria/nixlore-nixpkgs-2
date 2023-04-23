From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Sun, 23 Apr 2023 13:59:10 +0000
Message-ID: <224611.rc1174586577@nixpkgs.nixlore.dev>
In-Reply-To: <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1174586577
X-GitHub-Login: roberth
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

It would be nicer to have something like this, unconditionally; turning the old serverProperties into an "extraConfig" type of deal.

```suggestion
      pkgs.runCommandLocal "server.properties" {
        text = cfg.serverProperties;
        passAsFile = ["text"]; # iirc
        settings = generator "server.properties" stringlySettings;
      } ''
        cp $settings $out
        cat $textFile >>$out
      '';
```
