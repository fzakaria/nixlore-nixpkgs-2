From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache-kafka: add mirrormaker options
Date: Wed, 20 Oct 2021 14:07:03 +0000
Message-ID: <142078.rc732816053@nixpkgs.nixlore.dev>
In-Reply-To: <142078.patch.cfe56a722e24@nixpkgs.nixlore.dev>
References: <142078@nixpkgs.nixlore.dev> <142078.patch.cfe56a722e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142078#discussion_r732816053
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka/mirrormaker.nix b/nixos/modules/services/misc/apache-kafka/mirrormaker.nix
> @@ -0,0 +1,75 @@
> [...]
> +              producerProperties = pkgs.writeText "producer.properties" ''
> +                bootstrap.servers = ${mmOpts.producer.bootstrapServers}
> +                ${mmOpts.producer.extraConfig}
> +              '';
> +            in
> +            {
> +              ExecStart = ''${mmOpts.package}/bin/kafka-mirrormaker.sh \
> +            --consumer.config ${consumerProperties} --producer.config ${producerProperties} \

```suggestion
            --consumer.config ${consumerProperties} --producer.config ${producerProperties} --num.streams ${mmOpts.streams} \
```
