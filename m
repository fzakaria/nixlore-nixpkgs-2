From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 10:16:04 +0000
Message-ID: <240982.rc1249409984@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249397986@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249397986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249409984
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +    };
> +
> +    systemd.services.jool-siit = lib.mkIf cfg.siit.enable {
> +      description = "Jool, SIIT setup";
> +      documentation = [ "https://nicmx.github.io/Jool/en/documentation.html" ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      reloadIfChanged = true;

Thanks, I forgot to remove this.
