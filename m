From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Sun, 09 Aug 2020 02:06:54 +0000
Message-ID: <94917.rc467525167@nixpkgs.nixlore.dev>
In-Reply-To: <94917.rc467459327@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev> <94917.rc467459327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#discussion_r467525167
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

Done here: https://github.com/NixOS/nixpkgs/pull/94983
