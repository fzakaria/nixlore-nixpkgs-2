From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cassandra: Add cfg.extraEnvSh
Date: Wed, 07 Oct 2020 09:01:14 +0000
Message-ID: <98107.rc500851728@nixpkgs.nixlore.dev>
In-Reply-To: <98107.rc500715025@nixpkgs.nixlore.dev>
References: <98107@nixpkgs.nixlore.dev> <98107.rc500715025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98107#discussion_r500851728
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

Ahh, right! The second line is required to make it an environment variable in the first place.
