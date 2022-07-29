From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Fri, 29 Jul 2022 16:00:09 +0000
Message-ID: <167388.rc933414247@nixpkgs.nixlore.dev>
In-Reply-To: <167388.rc931320244@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.rc931320244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933414247
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/logiops/default.nix b/nixos/modules/hardware/logiops/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.udev.packages = [ pkgs.logitech-udev-rules ];
> +    environment.etc."logid.cfg".source =
> +      (pkgs.formats.libconfig { }).generate "logid.cfg" cfg.settings;
> +
> +    systemd.packages = [ cfg.package ];

The latest release has `logid::reload` commented out. The HUP isn't caught and `$MAINPID` gets killed. I'll make it complain about that instead. (Or maybe I'll just remove the ExecReload=)
