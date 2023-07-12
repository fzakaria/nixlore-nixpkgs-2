From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 12 Jul 2023 13:51:32 +0000
Message-ID: <201562.rc1261214553@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256482184@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256482184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1261214553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,114 @@
> [...]
> +        # Use the conf derivation if not otherwise specified.
> +        ({ config_path = conf; } // cfg.flags)));
> +
> +  osqueryi = pkgs.runCommand "osqueryi" { nativeBuildInputs = [ pkgs.makeWrapper ]; } ''
> +    mkdir -p $out/bin
> +    ln -s ${pkgs.osquery}/bin/osqueryi $out/bin/osqueryi
> +    wrapProgram $out/bin/osqueryi \
> +      --add-flags "--flagfile ${flagfile}"

We would be avoiding an extra package and make the package easier to use outside of the module
