From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Thu, 19 Oct 2023 14:33:01 +0000
Message-ID: <255675.rc1365650058@nixpkgs.nixlore.dev>
In-Reply-To: <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev> <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#discussion_r1365650058
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
> @@ -0,0 +1,96 @@
> [...]
> +        pkgs.dolphin-stylized
> +        libsForQt5.konsole # for terminal panel
> +      ] ++ cfg.extraPackages
> +      ++ cfg.stylePackages;
> +    };
> +
> +    # for mounting hard drives
> +    services.udisks2.enable = true;

I'm not entirely sure that this is a safe assumption to make. Aren't there competing implementations? Personally I've spent several years mounting stuff manually, but that might just be me being stupid.

In any case, I think it at least should be `lib.mkDefault true`, to make it easier for the user to override back again.
