From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uvesafb: init
Date: Sun, 23 Oct 2022 07:00:53 +0000
Message-ID: <197229.rc1002651595@nixpkgs.nixlore.dev>
In-Reply-To: <197229.patch.d31cf8ca0cbf@nixpkgs.nixlore.dev>
References: <197229@nixpkgs.nixlore.dev> <197229.patch.d31cf8ca0cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197229#discussion_r1002651595
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/uvesafb.nix b/nixos/modules/system/boot/uvesafb.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +      v86d.package = lib.mkOption {
> +        type = lib.types.package;
> +
> +        description = lib.mdDoc "Which v86d package to use with uvesafb";
> +
> +        defaultText = "config.boot.kernelPackages.v86d.overrideAttrs (old: {
> +          hardeningDisable = [ \"all\" ];

Why not be use `` so you can avoid escaping here?
