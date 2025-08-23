From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 23 Aug 2025 08:41:48 +0000
Message-ID: <216245.rc2295498246@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2295498246
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,74 @@
> [...]
> +        after = targets ++ [ "dev-${cfg.device}.device" ];
> +      };
> +
> +    systemd.tmpfiles.settings."80-linux-enable-ir-emitter" = {
> +      "/var/lib/linux-enable-ir-emitter".d = {
> +        type = "d";
> +        mode = "0755";
> +      };

This already gets created by systemd using `StateDirectory`
