From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: check config file syntax at build time
Date: Sat, 11 Jul 2020 18:52:36 +0000
Message-ID: <92929.rc453223608@nixpkgs.nixlore.dev>
In-Reply-To: <92929.rc453221090@nixpkgs.nixlore.dev>
References: <92929@nixpkgs.nixlore.dev> <92929.rc453221090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92929#discussion_r453223608
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -23,6 +23,11 @@ let
>        ${cfg.extraConfig}
>      ''; 
>  
> +  configFileCheck = pkgs.runCommand "postgresql-configfile-check" {} ''
> +    ${cfg.package}/bin/postgres -D${configFile} -C config_file >/dev/null

this approach does not work so well for postgresql because the right version of the package should be used...
