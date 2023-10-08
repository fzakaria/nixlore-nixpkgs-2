From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Let Chrony control/track RTC drift
Date: Sun, 08 Oct 2023 09:14:09 +0000
Message-ID: <259405.rc1349657914@nixpkgs.nixlore.dev>
In-Reply-To: <259405.rc1349561544@nixpkgs.nixlore.dev>
References: <259405@nixpkgs.nixlore.dev> <259405.rc1349561544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259405#discussion_r1349657914
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -85,6 +88,33 @@ in
> [...]
> +        type = types.bool;
> +        default = true;
> +        description = lib.mdDoc ''
> +          Enable tracking of the RTC offset to the system clock and automatic trimming.
> +          See also [](#opt-services.chrony.autotrimThreshold)
> +
> +          ::: {.note}
> +          This is not compatible with the `rtcsync` directive, which naively syncs the RTC time every 11 minutes.

Added the assertion, it should only trigger when the statement is actually included.
