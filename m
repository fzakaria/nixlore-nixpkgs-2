From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Sat, 08 Aug 2020 12:14:19 +0000
Message-ID: <94917.rc467459327@nixpkgs.nixlore.dev>
In-Reply-To: <94917.patch.f33329677676@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev> <94917.patch.f33329677676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#discussion_r467459327
X-GitHub-Login: aanderse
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

You only use this once. If you think this is useful I suggest a separate PR and add to our `lib`.
