From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Tue, 26 Oct 2021 19:26:44 +0000
Message-ID: <142758.rc736852954@nixpkgs.nixlore.dev>
In-Reply-To: <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r736852954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,193 @@
> [...]
> +                        "--config" registrationFile
> +                        "--listen-address" (lib.escapeShellArg cfg.address)
> +                        "--listen-port" (toString cfg.port)
> +                    ]
> +                    ++ (lib.optionals (cfg.owner != null) [
> +                        "--owner" (lib.escapeShellArg cfg.owner)
> +                    ])
> +                    ++ [

```suggestion
                    ] ++ lib.optional (cfg.owner != null) "--owner" (lib.escapeShellArg cfg.owner
                    ++ [
```
