From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Sat, 06 Mar 2021 10:57:08 +0000
Message-ID: <113940.rc588867464@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r588867464
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee/bee.nix b/nixos/modules/services/networking/bee/bee.nix
> @@ -0,0 +1,274 @@
> [...]
> +          swap-endpoint        = lib.mkDefault "https://rpc.slock.it/goerli";
> +        };
> +
> +        systemd.services = listToAttrs (forEach serviceEntries (x: elemAt x 1));
> +
> +        environment.systemPackages =
> +          let
> +            # TODO this can probably be done much better

same
