From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Tue, 31 Oct 2023 08:43:42 +0000
Message-ID: <224611.rc1377232019@nixpkgs.nixlore.dev>
In-Reply-To: <224611.rc1376774501@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.rc1376774501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1377232019
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
> @@ -112,27 +160,49 @@ in {
> [...]
> +      [ "services" "apache-kafka" "settings" ''zookeeper.connect'' ])
> +
> +    (mkRemovedOptionModule [ "services" "apache-kafka" "port" ]
> +      "Please see services.apache-kafka.settings.listeners and its documentation instead")
> +    (mkRemovedOptionModule [ "services" "apache-kafka" "hostname" ]
> +      "Please see services.apache-kafka.settings.listeners and its documentation instead")
> +    (mkRemovedOptionModule [ "services" "apache-kafka" "extraProperties" ]
> +      "Please see services.apache-kafka.settings and its documentation instead")

I'm not sure I understood this review comment, sorry. Did you notice that each message differs where I have referred to the new `settings`-based option instead? Or what did you intend with the let-binding?
