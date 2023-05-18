From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: configure init service only if systemService is enabled
Date: Thu, 18 May 2023 21:00:44 +0000
Message-ID: <232705.rc1198299178@nixpkgs.nixlore.dev>
In-Reply-To: <232705.patch.ef94fa6958e0@nixpkgs.nixlore.dev>
References: <232705@nixpkgs.nixlore.dev> <232705.patch.ef94fa6958e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232705#discussion_r1198299178
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -615,7 +615,7 @@ in {
>            ];
>          };
>        };
> -      syncthing-init = mkIf (cfg.settings != {}) {
> +      syncthing-init = mkIf (cfg.settings != {} && cfg.systemService) {

As mentioned in [my comment at #232679](https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1553633678), I'm not sure I understand the idea behind putting this logic here. Even if we go with it, this is a new behavior, and it should be documented both in the release notes, and in the service options.
