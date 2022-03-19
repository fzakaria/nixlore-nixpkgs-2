From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Sat, 19 Mar 2022 11:07:46 +0000
Message-ID: <164016.rc830471491@nixpkgs.nixlore.dev>
In-Reply-To: <164016.rc829834273@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.rc829834273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r830471491
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
> @@ -0,0 +1,157 @@
> [...]
> +    };
> +
> +    systemd.additionalUpstreamUserUnits = mkOption {
> +      default = [];
> +      type = types.listOf types.str;
> +      example = [];
> +      description = ''
> +        Additional user units shipped with systemd that shall be enabled.

I've opted for expanding on the description a bit more to mention per-user systemd instances and also make the option internal.
