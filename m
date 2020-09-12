From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-usb-redirection: init
Date: Sat, 12 Sep 2020 10:01:20 +0000
Message-ID: <97826.rc487392998@nixpkgs.nixlore.dev>
In-Reply-To: <97826.rc487392456@nixpkgs.nixlore.dev>
References: <97826@nixpkgs.nixlore.dev> <97826.rc487392456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97826#discussion_r487392998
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

Could you also add a comment that this is for installing polkit actions?
