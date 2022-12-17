From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 17 Dec 2022 14:31:22 +0000
Message-ID: <192285.rc1051410232@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049102836@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049102836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1051410232
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +                  type = types.nonEmptyStr;
> +                  description = mdDoc "Instance description.";
> +                };
> +
> +                static_dir = mkOption {
> +                  type = absolutePath;
> +                  visible = false;
> +                  default = "${cfg.stateDir}/static";

I added a derivation for one of the standard emoji packs.

The static directory is now generated using a derivation. It relies on `cp --reflink=auto` as symlinks might break confinement and hard links between store paths cannot be created in the derivation itself.

I am not completely satisfied with this solution and a bit unsure about what should be covered by the default derivation. I included terms of service, frontends and emoji packs, but the favicon and robots.txt might be interesting as well.

I feel that a named derivation would be useful so that it can be used as input for custom derivations, but I am still unsure about how to best achieve this. You mentioned using an overlay for this, and for a moment I also considered a read‐only config option.
