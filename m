From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Tue, 07 Dec 2021 18:55:41 +0000
Message-ID: <148541.rc764278531@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762494098@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762494098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r764278531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,203 @@
> [...]
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +        };
> +
> +        preStart = ''
> +          set -x
> +          # we remove config to have no complexity when creating the required files/directories
> +          mkdir config || true

No, it wouldn't. From the man page:
``` 
-p, --parents
no error if existing, make parent directories as needed, with their file modes unaffected by any -m option.

```
