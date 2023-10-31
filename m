From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Tue, 31 Oct 2023 08:41:45 +0000
Message-ID: <224611.rc1377229799@nixpkgs.nixlore.dev>
In-Reply-To: <224611.rc1376753627@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.rc1376753627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1377229799
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -264,6 +264,11 @@
>  
>  - The binary of the package `cloud-sql-proxy` has changed from `cloud_sql_proxy` to `cloud-sql-proxy`.
>  
> +- The module `services.apache-kafka` was largely rewritten and has certain breaking changes. To be precise, this means that the following things have changed:
> +
> +  - Most settings has been migrated under [services.apache-kafka.settings](#opt-services.apache-kafka.settings) which is an attribute-set that will be converted into Apache Kafka's .properties config format. This means that the [Broker Configs documentation](https://kafka.apache.org/documentation/#brokerconfigs) should be followed closely and that the module is less opinionated. Note that dotted options in the upstream docs do _not_ correspond to nested Nix attrsets, but instead as quoted top level `settings` attributes, as in `services.apache-kafka.settings."broker.id"`, NOT `services.apache-kafka.settings.broker.id`. Care should be taken, especially when migrating clusters from the old module, to ensure that the same intended configuration is reproduced faithfully via `settings` alone.

I have tried to cut back on the release note and I have implemented the new option as you suggested, enforcing a `mkForce` for the `configFiles.serverProperties` by setting it in `config`.

I have added a note to the manual on how to build this, as you said.
