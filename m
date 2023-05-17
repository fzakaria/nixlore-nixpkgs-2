From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Wed, 17 May 2023 14:04:37 +0000
Message-ID: <226088.rc1196577963@nixpkgs.nixlore.dev>
In-Reply-To: <226088.rc1196542347@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.rc1196542347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1196577963
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -616,7 +610,7 @@ in {
>          };
>        };
>        syncthing-init = mkIf (
> -        cfg.devices != {} || cfg.folders != {} || cfg.extraOptions != {}
> +        cfg.settings.devices != {} || cfg.folders != {} || cfg.extraOptions != {}

That condition hasn't prevented the `syncthing-init.service` from being generated, and this is not the issue @azahi is experiencing. It is still worth fixing though.
