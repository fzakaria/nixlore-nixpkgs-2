From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Mon, 10 Aug 2020 00:52:09 +0000
Message-ID: <94917.rc467651036@nixpkgs.nixlore.dev>
In-Reply-To: <94917.rc467459327@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev> <94917.rc467459327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#discussion_r467651036
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
> @@ -0,0 +1,169 @@
> [...]
> +  settingsFile = pkgs.writeText "biboumi.cfg" (
> +    generators.toKeyValue {
> +      mkKeyValue = k: v:
> +        if v == null then ""
> +        else generators.mkKeyValueDefault {} "=" k v;
> +    } cfg.settings);
> +  need_CAP_NET_BIND_SERVICE = cfg.settings.identd_port != 0 && cfg.settings.identd_port < 1024;
> +  mkDisableOption = name: mkEnableOption name // { default = true; example = false; };

Since `openFirewall` no longer defaults to `true`, there is no dependency on https://github.com/NixOS/nixpkgs/pull/94983 anymore.
