From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 12 Mar 2022 16:20:27 +0000
Message-ID: <162624.rc825321036@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825321036
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,227 @@
> [...]
> +  pkg = (pkgs.netbox.overrideAttrs (old: {
> +    installPhase = old.installPhase + ''
> +      ln -s ${configFile} $out/opt/netbox/netbox/netbox/configuration.py
> +    '' + optionalString cfg.enableLdap ''
> +      ln -s ${ldapConfigPath} $out/opt/netbox/netbox/netbox/ldap_config.py
> +    '';
> +  })).override {
> +    plugins = ps: ((cfg.plugins ps)

At some point, we will have to think on how we want to configure plugins, see: <https://github.com/N-Multifibra/netbox-proxbox> but I think for now, it's okay.
