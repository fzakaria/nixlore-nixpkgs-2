From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 28 Oct 2021 11:25:46 +0000
Message-ID: <143060.rc738293651@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.9e5d0a94581e@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.9e5d0a94581e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r738293651
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -238,10 +242,40 @@ in {
> [...]
> +              '';
> +              type = types.nullOr types.path;
> +            };
>            };
>          }));
>        };
>  
> +      autoPreserveArgvZero = mkOption {

Why this option is needed? If user want to set to false (is this even a case?), they can still override `boot.binfmt.registrations`.
