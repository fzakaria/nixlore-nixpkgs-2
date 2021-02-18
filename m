From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 18 Feb 2021 22:38:59 +0000
Message-ID: <107382.rc578797160@nixpkgs.nixlore.dev>
In-Reply-To: <107382.rc578787275@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.rc578787275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r578797160
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -202,12 +202,22 @@ in
> [...]
> +          be written into file <filename>99-local.rules</filename>. Thus
> +          they are read and applied after all other rules.
> +        '';
> +      };
> +
> +      extraRules = mkOption {
> +        default = "";
> +        type = types.lines;

Good idea, I'll grab this example.
