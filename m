From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 28 Oct 2021 18:29:42 +0000
Message-ID: <143060.rc738648864@nixpkgs.nixlore.dev>
In-Reply-To: <143060.rc738293651@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.rc738293651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r738648864
X-GitHub-Login: zhaofengli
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

Sure, since I think the original behavior is never desirable. I'll remove the test on the old behavior as well.
