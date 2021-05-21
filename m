From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Fri, 21 May 2021 21:20:18 +0000
Message-ID: <123053.rc637238808@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc637205826@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc637205826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r637238808
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atop.nix b/nixos/modules/programs/atop.nix
> @@ -12,11 +12,83 @@ in
> [...]
> +          description = ''
> +            Whether to install and enable the netatop kernel module.
> +            Note: this sets the kernel taint flag "O" for loading out-of-tree modules.
> +          '';
> +        };
> +        package = mkOption {
> +          type = types.package;
> +          default = config.boot.kernelPackages.netatop;

https://github.com/NixOS/nixpkgs/pull/123926
