From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 04 Jun 2022 18:08:58 +0000
Message-ID: <175919.rc889600748@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r889600748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,184 @@
> [...]
> +    REGISTRATION_OPEN = boolToPython cfg.registrationOpen;
> +  } // cfg.extraConfig;
> +
> +  environmentFile = pkgs.writeText "healthchecks-environment" (lib.generators.toKeyValue {} environment);
> +
> +  healthchecksManageScript = with pkgs; (writeShellScriptBin "healthchecks" ''
> +    sudo -u healthchecks sh <<EOF
> +      export $(cat ${environmentFile} | xargs);

Not sure if we need quoting here.
