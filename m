From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Thu, 13 Aug 2020 09:31:56 +0000
Message-ID: <93457.rc469822938@nixpkgs.nixlore.dev>
In-Reply-To: <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r469822938
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor-suid.nix b/nixos/modules/security/apparmor-suid.nix
> @@ -21,29 +21,39 @@ with lib;
> [...]
> +        ${getLib pkgs.stdenv.cc.libc}/lib/gconv/gconv-modules r,
> +        ${getLib pkgs.glibcLocales}/lib/locale/locale-archive r,
> +        ${getLib pkgs.attr.out}/lib/libattr.so* mr,
> +        ${getLib pkgs.libcap.lib}/lib/libcap.so* mr,
> +        ${getLib pkgs.libcap_ng}/lib/libcap-ng.so* mr,
> +        ${getLib pkgs.libidn2}/lib/libidn2.so* mr,
> +        ${getLib pkgs.libunistring}/lib/libunistring.so* mr,
> +        ${getLib pkgs.nettle}/lib/libnettle.so* mr,

how about generating this in nix with the closure of pkgs.ping?
