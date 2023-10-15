From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Sun, 15 Oct 2023 10:27:53 +0000
Message-ID: <243476.rc1359849889@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1359754131@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1359754131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1359849889
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/ayatana-indicators.nix b/nixos/modules/services/desktops/ayatana-indicators.nix
> @@ -0,0 +1,54 @@
> [...]
> +  options.services.ayatana-indicators = {
> +    enable = lib.mkEnableOption (lib.mdDoc ''
> +      Ayatana Indicators, a continuation of Canonical's Application Indicators
> +    '');
> +
> +    packages = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      default = [ ];

There will be multiple indicator packages, both [upstream Ayatana ones](https://github.com/AyatanaIndicators/?q=ayatana-indicator-) and [Lomiri-specific ones](https://gitlab.com/ubports/development/core?filter=indicator) which provide different/further functionalities. As for the default, I think I'll need to rethink & retest abit how all of this can work inside & outside of Lomiri.

For more context:
- The upstream Ayatana ones have optional enhancements for Lomiri, which require building them and the `libayatana-common` they use. They use the same binary & service names as the "vanilla" versions, so having different variants of the same indicator packages in here would be :boom:.
- Outside of Lomiri, users should be able to chose which indicators they want.
- But when using Lomiri, some indicators are expected to be present to provide core functionalities (`ayatana-indicator-session` is its *only* way of providing a graphical logout & shutdown, AFAICT).

I'll try to ~~steal~~ *get inspired by* how Debian handles this. I assume they just enable the optional Lomiri enhancements and non-Lomiri use-cases deal with the additional deps. Which wouldn't be great, but so much easier to manage & wrap one's head around.
