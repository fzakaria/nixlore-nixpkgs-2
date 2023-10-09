From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Let Chrony control/track RTC drift
Date: Mon, 09 Oct 2023 16:30:34 +0000
Message-ID: <259405.rc1350529187@nixpkgs.nixlore.dev>
In-Reply-To: <259405.rc1350136022@nixpkgs.nixlore.dev>
References: <259405@nixpkgs.nixlore.dev> <259405.rc1350136022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259405#discussion_r1350529187
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -85,6 +88,33 @@ in
> [...]
> +          especially on intermittently running devices, where the RTC is very relevant.
> +          :::
> +        '';
> +      };
> +
> +      autotrimThreshold = mkOption {
> +        type = types.ints.positive;
> +        default = 30;

Keep in mind that chrony will sync the system clock accurately, as it uses the recorded RTC drift/offset.
So at maximum, the system clock will be less than 30 seconds off *until* chrony starts, so a few seconds after boot it'll hopefully be more accurate than if it was just synced on time on every shutdown/every 11 minutes.

Generally letting chrony have more range until it needs to correct the drift will presumably result in a more accurate drift approximation.
As the RTC does not have the ability to fine tune the rate, it relies on this offset.

This is the value shown in the manpage example and I am unsure if it'd be better to set it to something different.
