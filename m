From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Tue, 18 May 2021 08:10:28 +0000
Message-ID: <107938.rc634146181@nixpkgs.nixlore.dev>
In-Reply-To: <107938.patch.f2d7a78c2b21@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev> <107938.patch.f2d7a78c2b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#discussion_r634146181
X-GitHub-Login: dotlambda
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

```suggestion
  mkEnvironment = cfg: {
```
But actually, I don't know why I chose to let those functions have an argument `cfg`. That can just be dropped.
