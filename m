From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Mon, 10 Jun 2024 14:53:36 +0000
Message-ID: <258058.rc1633393954@nixpkgs.nixlore.dev>
In-Reply-To: <258058.patch.7645dde0593c@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev> <258058.patch.7645dde0593c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#discussion_r1633393954
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -174,7 +174,9 @@ in
>          };
>        };
>  
> -      package = mkPackageOption pkgs "transmission" {};
> +      package = mkPackageOption pkgs "transmission_3" {
> +        example = "pkgs.transmission_4";
> +      };

The documentation will make more sense with:

```suggestion
      package = mkPackageOption pkgs "transmission" {
        default = [ "transmission_3" ];
        example = "pkgs.transmission_4";
      };
```
