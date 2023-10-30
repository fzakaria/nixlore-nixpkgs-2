From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Mon, 30 Oct 2023 20:24:26 +0000
Message-ID: <224611.rc1376761899@nixpkgs.nixlore.dev>
In-Reply-To: <224611.rc1376753627@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.rc1376753627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1376761899
X-GitHub-Login: roberth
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

> Care should be taken,

How do I review my new file?
It would be nice to be able to be able to do `nix-build <nixpkgs/nixos> -A config.services.apache-kafka.configFiles.serverProperties` (assuming a "locally" deployed evaluation, which users can reasonably extrapolate from).
This would involve turning `serverConfig` binding into aforementioned option.

I think all three/four elements are relevant in that name
- _config_ as opposed to paths for stateful things
- _files_ to indicate that we're talking about a file path, and a file that's built with a derivation, as opposed to an attrset.
  -  Someone could also use this to provide a file path to a mutable location if that's what they're into. I'd say let them use `mkForce` to achieve that, because I assume their use case is somewhat unsupported.
- _serverProperties_ the name, reformatted for simplicity
