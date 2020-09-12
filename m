From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-usb-redirection: init
Date: Sat, 12 Sep 2020 09:54:47 +0000
Message-ID: <97826.rc487392456@nixpkgs.nixlore.dev>
In-Reply-To: <97826.patch.ad7b27b4c848@nixpkgs.nixlore.dev>
References: <97826@nixpkgs.nixlore.dev> <97826.patch.ad7b27b4c848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97826#discussion_r487392456
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/spice-usb-redirection.nix b/nixos/modules/virtualisation/spice-usb-redirection.nix
> @@ -0,0 +1,21 @@
> [...]
> +      connected to this machine to libvirt VMs, both local and
> +      remote. Note that this allows users arbitrary access to USB
> +      devices.
> +    '';
> +  };
> +
> +  config = lib.mkIf config.virtualisation.spiceUSBRedirection.enable {
> +    environment.systemPackages = [ pkgs.spice_gtk ];

`spice_gtk` is a legacy alias that is not available with `allowAliases = false`
