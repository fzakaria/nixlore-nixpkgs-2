From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 13 Jul 2023 11:27:17 +0000
Message-ID: <201562.rc1262423096@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256482184@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256482184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1262423096
X-GitHub-Login: RaitoBezarius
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

I agree with @nlewo here, but there should be a way to make available the modified osquery for local administrators or something so they don't have to figure where is the correct flagfile to pass.
