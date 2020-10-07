From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cassandra: Add cfg.extraEnvSh
Date: Wed, 07 Oct 2020 03:21:21 +0000
Message-ID: <98107.rc500715025@nixpkgs.nixlore.dev>
In-Reply-To: <98107.patch.2d2612a02083@nixpkgs.nixlore.dev>
References: <98107@nixpkgs.nixlore.dev> <98107.patch.2d2612a02083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98107#discussion_r500715025
X-GitHub-Login: JohnAZoidberg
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

This is necessary for `passAsFile`? Or could you do `passAsFile = [ "cfg.extraEnvSh" ];`?
