From: "InfinityGhost" <InfinityGhost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: init at 0.4.2/add module
Date: Tue, 29 Dec 2020 07:27:48 +0000
Message-ID: <107638.rc549598588@nixpkgs.nixlore.dev>
In-Reply-To: <107638.patch.791ef2e848cd@nixpkgs.nixlore.dev>
References: <107638@nixpkgs.nixlore.dev> <107638.patch.791ef2e848cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107638#discussion_r549598588
X-GitHub-Login: InfinityGhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/opentabletdriver.nix b/nixos/modules/hardware/opentabletdriver.nix
> @@ -0,0 +1,58 @@
> [...]
> +          Enable OpenTabletDriver udev rules and blacklist kernel modules known
> +          to conflict with OpenTabletDriver.
> +        '';
> +      };
> +
> +      blacklistedKernelModules = mkOption {
> +        type = types.listOf types.str;
> +        default = [ "hid-uclogic" ];

I would also include `wacom` here as well, although it isn't as breaking as `hid-uclogic` is.
