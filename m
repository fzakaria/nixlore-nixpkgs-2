From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 04 Jun 2022 16:54:41 +0000
Message-ID: <175919.rc889594172@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888847257@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888847257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r889594172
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

@SuperSandro2000 I just implemented a solution using EnvironmentFile. The healthchecksManageScript wrapper became a bit more hacky and could probably be improved but it seems to work and configuration handling in general is much better than before IMO.

Note that we still need a minimal local_settings.py to source STATIC_ROOT from an env var and to introduce SECRET_KEY_FILE to avoid writing the secret key to the nix store.
