From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 22 Nov 2022 14:14:56 +0000
Message-ID: <201562.rc1029384299@nixpkgs.nixlore.dev>
In-Reply-To: <201562.r1190134801@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.r1190134801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1029384299
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/flags.nix b/nixos/modules/services/monitoring/osquery/flags.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # flagfile is the file containing osquery command line flags to be provided to the application using the special --flagfile option.
> +  flagfile = pkgs.writeText "osquery.flags"
> +    (concatStringsSep "\n"
> +      (mapAttrsToList (name: value: "--${name}=${value}")
> +        # Use the conf derivation if not otherwise specified.
> +        ({ config_path = conf; } // cfg.flags)));
> +
> +  # runtimeValue etermines the runtime value for an osquery flag from the configuration hierarchy including the filesystem configuration file.

nit: "etermines"
