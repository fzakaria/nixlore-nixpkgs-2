From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardware/hackrf: new module
Date: Fri, 31 Dec 2021 16:34:49 +0000
Message-ID: <152770.rc777031711@nixpkgs.nixlore.dev>
In-Reply-To: <152770.rc776918469@nixpkgs.nixlore.dev>
References: <152770@nixpkgs.nixlore.dev> <152770.rc776918469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152770#discussion_r777031711
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/hackrf.nix b/nixos/modules/hardware/hackrf.nix
> @@ -0,0 +1,19 @@
> [...]
> +      Enables hackrf udev rules and ensures 'plugdev' group exists.
> +      This is a prerequisite to using HackRF devices without being root, since HackRF USB descriptors will be owned by plugdev through udev
> +    '';
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.udev.packages = [ pkgs.hackrf ];
> +    users.groups.plugdev = { };

I also thought it was broader than ideal at first, but it is the same group as used in the `rtl-sdr` module (and for the same reason). I figured using the same group made sense since both are for SDR hardware.
