From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 11 Feb 2024 04:54:09 +0000
Message-ID: <216245.rc1485463074@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1485463074
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,62 @@
> [...]
> +      description = "Enable the infrared emitter";
> +      script = "${getExe cfg.package} run";
> +
> +      wantedBy = targets ++ [ "multi-user.target" ];
> +      after = targets ++ [ "dev-${cfg.device}.device" ];
> +    };
> +
> +    systemd.tmpfiles.rules = [

would be nice to see `systemd.tmpfiles.settings.` used instead here.
