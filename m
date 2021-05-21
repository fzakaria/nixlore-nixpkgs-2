From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Fri, 21 May 2021 21:14:18 +0000
Message-ID: <123053.rc637236016@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc637205826@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc637205826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r637236016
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

Hey @samueldr, sorry I broke your website build :-(
I'm opening a PR momentarily adding defaultTexts.
I'm having a problem with the tests locally, but I think I've got a fix already.
