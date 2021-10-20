From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache-kafka: add mirrormaker options
Date: Wed, 20 Oct 2021 14:19:58 +0000
Message-ID: <142078.rc732829560@nixpkgs.nixlore.dev>
In-Reply-To: <142078.patch.cfe56a722e24@nixpkgs.nixlore.dev>
References: <142078@nixpkgs.nixlore.dev> <142078.patch.cfe56a722e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142078#discussion_r732829560
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka/mirrormaker.nix b/nixos/modules/services/misc/apache-kafka/mirrormaker.nix
> @@ -0,0 +1,75 @@
> [...]
> +          environment = {
> +            KAFKA_HEAP_OPTS = mmOpts.heapOpts;
> +          };
> +          serviceConfig =
> +            let
> +              consumerProperties = pkgs.writeText "consumer.properties" ''
> +                bootstrap.servers = ${mmOpts.consumer.bootstrapServers}
> +                group.id = ${mmOpts.consumer.groupId}

```suggestion
                group.id = ${mmOpts.consumer.groupId}
                ${mmOpts.consumer.extraConfig}
```
