From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Thu, 18 Aug 2022 20:29:30 +0000
Message-ID: <155426.rc949569785@nixpkgs.nixlore.dev>
In-Reply-To: <155426.rc949541003@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.rc949541003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949569785
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
> @@ -0,0 +1,77 @@
> [...]
> +    permitRootLogin = "prohibit-password";
> +    passwordAuthentication = mkDefault false;
> +  };
> +
> +  ### Set networking config
> +  #
> +  networking = {
> +    usePredictableInterfaceNames = false;

Linode recommends turning it off and notes that the problem predictable interfaces tries to solve is irrelevant on their platform with only a single interface, but they do also state that turning it off is optional: https://www.linode.com/docs/guides/install-nixos-on-linode/#disable-predictable-interface-names

The Azure and GCP/GCE image generators for NixOS both turn off predictable names as well as the qemu-vm generator so it may be something users would expect (but I don't know enough to say for sure)
