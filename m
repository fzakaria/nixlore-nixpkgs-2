From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_=F0=9F=8F=A1_home-assistant:_spring_cleaning?=
Date: Tue, 01 Feb 2022 02:23:01 +0000
Message-ID: <157213.rc796222506@nixpkgs.nixlore.dev>
In-Reply-To: <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev> <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213#discussion_r796222506
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -81,42 +113,190 @@ in {
> [...]
> +      type = types.listOf (types.enum availableComponents);
> +      default = [
> +        # List of components required to complete the onboarding
> +        "default_config"
> +        "met"
> +        "esphome"
> +      ] ++ optionals (pkgs.stdenv.hostPlatform.isAarch32 || pkgs.stdenv.hostPlatform.isAarch64) [
> +        "rpi_power"

Is that the correct condition to match the target platform?
