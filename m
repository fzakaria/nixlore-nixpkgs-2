From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/octoprint: add package option
Date: Sun, 08 Aug 2021 04:26:01 +0000
Message-ID: <132910.rc684712531@nixpkgs.nixlore.dev>
In-Reply-To: <132910.rc684579423@nixpkgs.nixlore.dev>
References: <132910@nixpkgs.nixlore.dev> <132910.rc684579423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132910#discussion_r684712531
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

Best way would probably to be to create an overlay for the python package set, then build a `python.withPackage` environment with that overlay applied.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-override-a-python-package-how-to-override-a-python-package is what I'm talking about
