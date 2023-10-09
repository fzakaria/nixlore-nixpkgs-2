From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Let Chrony control/track RTC drift
Date: Mon, 09 Oct 2023 10:40:01 +0000
Message-ID: <259405.rc1350136022@nixpkgs.nixlore.dev>
In-Reply-To: <259405.patch.3f6988231a21@nixpkgs.nixlore.dev>
References: <259405@nixpkgs.nixlore.dev> <259405.patch.3f6988231a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259405#discussion_r1350136022
X-GitHub-Login: Tungsten842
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

30 seconds of maximum drift if the computer is offline seems like a lot, perhaps 10 is a better default?
