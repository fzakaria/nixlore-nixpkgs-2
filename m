From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2c: add module to set up i2c permissions
Date: Sat, 06 Feb 2021 12:19:44 +0000
Message-ID: <111996.rc571428970@nixpkgs.nixlore.dev>
In-Reply-To: <111996.rc571415089@nixpkgs.nixlore.dev>
References: <111996@nixpkgs.nixlore.dev> <111996.rc571415089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111996#discussion_r571428970
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/i2c.nix b/nixos/modules/hardware/i2c.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    users.groups = mkIf (cfg.group == "i2c") {
> +      i2c = { };
> +    };
> +
> +    services.udev.extraRules = ''
> +      # allow group ${cfg.group} use of i2c devices
> +      ACTION=="add", KERNEL=="i2c-[0-9]*", GROUP="${cfg.group}", MODE="666"

Obvious mistake, thank you for spotting it.
