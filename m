From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cassandra: Add cfg.extraEnvSh
Date: Wed, 07 Oct 2020 07:51:57 +0000
Message-ID: <98107.rc500807807@nixpkgs.nixlore.dev>
In-Reply-To: <98107.rc500715025@nixpkgs.nixlore.dev>
References: <98107@nixpkgs.nixlore.dev> <98107.rc500715025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98107#discussion_r500807807
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
> @@ -38,13 +38,18 @@ let
>        cassandraYaml = builtins.toJSON cassandraConfigWithAddresses;
>        cassandraEnvPkg = "${cfg.package}/conf/cassandra-env.sh";
>        cassandraLogbackConfig = pkgs.writeText "logback.xml" cfg.logbackConfig;
> +      passAsFile = [ "extraEnvSh" ];
> +      inherit (cfg) extraEnvSh;

Yes, those two lines pretty much sum up how it works.

It's [documented](https://nixos.org/manual/nix/stable/#sec-advanced-attributes) in the Nix manual if you'd like to know more.
