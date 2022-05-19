From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Thu, 19 May 2022 14:45:45 +0000
Message-ID: <172668.rc877162490@nixpkgs.nixlore.dev>
In-Reply-To: <172668.rc877057913@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev> <172668.rc877057913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#discussion_r877162490
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -35,8 +35,15 @@ with lib;
> [...]
>    services.spice-vdagentd.enable = true;
> +  services.qemuGuest.enable = true;
> +  virtualisation.vmware.guest.enable = true;
> +  virtualisation.hypervGuest.enable = true;
> +  services.xe-guest-utilities.enable = true;
> +  # The VirtualBox guest additions rely on an out-of-tree kernel module
> +  # which lags behind kernel releases, potentially causing broken builds.
> +  virtualisation.virtualbox.guest.enable = false;

I had the same idea when I first made them mkDefault, but on second thought, having to mkForce it makes semantically more sense. If the user-created configuration wishes to authoritatively disable the feature, then the user should use mkForce anyway.
