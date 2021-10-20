From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache-kafka: add mirrormaker options
Date: Wed, 20 Oct 2021 14:10:28 +0000
Message-ID: <142078.rc732819811@nixpkgs.nixlore.dev>
In-Reply-To: <142078.patch.cfe56a722e24@nixpkgs.nixlore.dev>
References: <142078@nixpkgs.nixlore.dev> <142078.patch.cfe56a722e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142078#discussion_r732819811
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka/mirrormaker.nix b/nixos/modules/services/misc/apache-kafka/mirrormaker.nix
> @@ -0,0 +1,75 @@
> [...]
> +          groupId = mkOption { type = str; description = "[`group.id`](https://jaceklaskowski.gitbooks.io/apache-kafka/content/kafka-properties-group-id.html) is the name of the consumer group a Kafka consumer belongs to."; };
> +          extraConfig = mkOption { type = str; description = "extra config options to add to `consumer.properties` ."; };
> +        };
> +        producer = {
> +          bootstrapServers = mkOption {
> +            type = str;
> +            description = "[`bootstrap.servers`](https://jaceklaskowski.gitbooks.io/apache-kafka/content/kafka-properties-bootstrap-servers.html?q=group.id) is a comma-separated list of host and port pairs that are the addresses of the Kafka brokers in a \" bootstrap \" Kafka cluster that a Kafka client connects to initially to bootstrap itself.";
> +          };

```suggestion
          };
          streams = mkOption {...}; # number of consumer threads
```
