From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Wed, 19 May 2021 02:32:12 +0000
Message-ID: <107938.rc634871823@nixpkgs.nixlore.dev>
In-Reply-To: <107938.rc634146181@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev> <107938.rc634146181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#discussion_r634871823
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -91,13 +91,17 @@ let
> [...]
> +      environment = mkBorgEnvironment cfg // {
>          inherit (cfg) extraArgs extraInitArgs extraCreateArgs extraPruneArgs;
> -      } // (mkPassEnv cfg) // cfg.environment;
> +      };
>        inherit (cfg) startAt;
>      };
>  
> +  mkBorgEnvironment = cfg: {

OK fixed.

`cfg` is not actually the service module config, but the per-repo config. So it needs to be a variable one way or another.
