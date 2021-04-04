From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Sun, 04 Apr 2021 17:19:10 +0000
Message-ID: <107382.rc606829701@nixpkgs.nixlore.dev>
In-Reply-To: <107382.rc606824936@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.rc606824936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r606829701
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -202,12 +202,26 @@ in
>          '';
>        };
>  
> -      extraRules = mkOption {
> +      initrdRules = mkOption {

I think renaming this option is fine - as long as we do this before the 20.05 branchoff, it probably doesn't even need the `mkRenamedOption` alias.
