From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 10 Dec 2022 23:33:21 +0000
Message-ID: <192285.rc1045149283@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1045149283
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1031 @@
> [...]
> +        "-kernel inet_dist_listen_max ${toString cfg.dist.portMax}"
> +      ]}" \
> +      RELEASE_COOKIE="$(<"$RUNTIME_DIRECTORY/cookie")" \
> +      RELEASE_NAME="akkoma" \
> +        exec "${cfg.package}/bin/$(basename "$0")" "$@"
> +    '';
> +  } ''
> +    target="$out/bin/pleroma"

Doesn't this do the same as `pkgs.writers.writeShellApplication` wrapped in a derivation that adds the second symlink? If so, consider doing that instead, as that allows us to keep this file agnostic of things like shellcheck.
