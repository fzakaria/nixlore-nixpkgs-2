From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Mon, 30 Oct 2023 20:38:08 +0000
Message-ID: <224611.rc1376774501@nixpkgs.nixlore.dev>
In-Reply-To: <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1376774501
X-GitHub-Login: roberth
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

Will all users encounter these errors?

It would be great to tell them that they have to perform a non-trivial migration, where they should manually verify the correctness of their config. (Or am I reading too much into your earlier suggestion that it's less opinionated _and therefore breaking_? That was some inference on my part.)

A `let` binding would be appropriate for that piece of text then.
