From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 13:53:52 +0000
Message-ID: <192285.rc1049666016@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049102836@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049102836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049666016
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

> Do you mean "have a derivation that creates something with a couple of symlinks and copy it over at init time"? If not, how do you intend to accomodate those who wish to install emoji packs?

I’d just set the `static_dir` config option to a directory in the Nix store that contains everything, for example as symlinks, created through a derivation that puts everything together. This could then be overridden by a custom derivation, or pointed to a directory managed by the user as state.
