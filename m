From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Thu, 13 Jan 2022 22:33:56 +0000
Message-ID: <152160.rc784375792@nixpkgs.nixlore.dev>
In-Reply-To: <152160.patch.4016f19ce643@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev> <152160.patch.4016f19ce643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#discussion_r784375792
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,378 @@
> [...]
> +    ${setupEnv}
> +    export PYTHONPATH="${cfg.package.pythonPath}"
> +    test -e /var/lib/funkwhale/secret_key && {
> +      export $(cat /var/lib/funkwhale/secret_key | xargs)
> +    }
> +    ${optionalString (cfg.secretSettingsFile != null) "source ${cfg.secretSettingsFile}"}
> +      exec ${cfg.package}/bin/funkwhale "$@"
> +  '';

This currently gets installed into `/var/lib/funkwhale/bin/funkwhale`. It is required to import media as far as I can tell, so I wonder if we can somehow get it into PATH from inside this module.
