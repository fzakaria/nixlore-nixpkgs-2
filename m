From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc: apply recommendations from distrobuilder
Date: Tue, 29 Nov 2022 15:13:30 +0000
Message-ID: <203609.rc1034886705@nixpkgs.nixlore.dev>
In-Reply-To: <203609.patch.ecf7441d25f8@nixpkgs.nixlore.dev>
References: <203609@nixpkgs.nixlore.dev> <203609.patch.ecf7441d25f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203609#discussion_r1034886705
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -146,12 +146,31 @@ in
> [...]
> +          # Additional settings for privileged containers
> +          ProtectHome=no
> +          ProtectSystem=no
> +          PrivateDevices=no
> +          PrivateTmp=no
> +          ProtectKernelLogs=no
> +          ProtectKernelModules=no
> +          ReadWritePaths=

I'd prefer to see these put behind an option. The distrobuilder generator only enables them on privileged containers.
