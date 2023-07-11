From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 11 Jul 2023 16:57:27 +0000
Message-ID: <201562.rc1260012671@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256482184@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256482184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1260012671
X-GitHub-Login: nlewo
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

Yes we could but what would be the benefit? 
If needed, this could be moved later without impacting existing users. So, i would prefer to avoid doing it in this PR ;)
 
(Also, I'm not sure modifying the behavior of the binary in the osquery package is a good practice.)
