From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Tue, 25 Oct 2022 05:19:50 +0000
Message-ID: <185169.rc1004007249@nixpkgs.nixlore.dev>
In-Reply-To: <185169.rc999919191@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.rc999919191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r1004007249
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kafka.nix b/nixos/tests/kafka.nix
> @@ -74,6 +74,10 @@ let
>    }) { inherit system; });
>  
>  in with pkgs; {
> -  kafka_2_7  = makeKafkaTest "kafka_2_7"  apacheKafka_2_7;
>    kafka_2_8  = makeKafkaTest "kafka_2_8"  apacheKafka_2_8;
> +  kafka_3_0  = makeKafkaTest "kafka_3_0"  apacheKafka_3_0;
> +  kafka_3_1  = makeKafkaTest "kafka_3_1"  apacheKafka_3_1;
> +  kafka_3_2  = makeKafkaTest "kafka_3_2"  apacheKafka_3_2;

Yes, being able to roll back and forward within a NixOS version is very useful. I think it would be a good policy to simply, for a given $release, always keep whatever version was the newest in $oldrelease and drop all older versions.
