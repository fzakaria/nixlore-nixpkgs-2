From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Fri, 13 Oct 2023 10:11:19 +0000
Message-ID: <259357.rc1358066940@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1358066940
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> -        default = false;
> -        description = lib.mdDoc ''
> -          Require SSL for connections from clients.
> -        '';
> -      };
> +      enable = mkEnableOption ("the Quassel IRC client daemon");
>  
>        package = mkOption {

Not able to make a suggestion accross this entire block, but you can use this:

```suggestion
      package = lib.mkPackageOptionMD pkgs "quasselDaemon" { };
```
