From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: add package option
Date: Sat, 07 Aug 2021 03:58:26 +0000
Message-ID: <132910.rc684579423@nixpkgs.nixlore.dev>
In-Reply-To: <132910.patch.4b9ff65ad9b0@nixpkgs.nixlore.dev>
References: <132910@nixpkgs.nixlore.dev> <132910.patch.4b9ff65ad9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132910#discussion_r684579423
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/octoprint.nix b/nixos/modules/services/misc/octoprint.nix
> @@ -17,9 +17,7 @@ let
>  
>    cfgUpdate = pkgs.writeText "octoprint-config.yaml" (builtins.toJSON fullConfig);
>  
> -  pluginsEnv = package.python.withPackages (ps: [ps.octoprint] ++ (cfg.plugins ps));
> -
> -  package = pkgs.octoprint;
> +  pluginsEnv = cfg.package.python.withPackages (ps: [ps.octoprint] ++ (cfg.plugins ps));

this is probably not the intended effect, as the `package` which gets passed gets replaced by the one which exists in the python3Packages set
