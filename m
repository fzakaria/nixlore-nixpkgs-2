From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 12:36:12 +0000
Message-ID: <175919.rc888902944@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888847257@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888847257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888902944
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,216 @@
> [...]
> +
> +      ${cfg.extraConfig}
> +    '';
> +  };
> +  pkg = (pkgs.healthchecks.overrideAttrs (old: {
> +    installPhase = old.installPhase + ''
> +      ln -s ${localSettingsFile} $out/opt/healthchecks/hc/local_settings.py
> +    '';

Hm.. this is how it's done in netbox atm, but that's a very valid concern. An alternative would be to patch settings.py to load local_settings from somewhere else, but for that we would need a path which is known at build time. Not sure what's the best way forward here, will investigate how other django apps in nixpkgs approach this problem.
