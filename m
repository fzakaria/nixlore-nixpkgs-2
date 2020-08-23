From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Sun, 23 Aug 2020 02:12:46 +0000
Message-ID: <93457.rc475159535@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc469822938@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc469822938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r475159535
X-GitHub-Login: ju1m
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

@symphorien I've tried something along these lines using generic rules, this should indeed ease a lot the writing of new profiles, but we should also always check the generated result because it's easy to add useless packages in the closure, and even a single package may itself provide multiple executables/outputs causing a closure much bigger than what is required for running only one of its executables. This is unlikely to allow access to secret/problematic files but it would not be clean. Also, note that `pkgs.ping` is not the `pkgs.iputils`'s `ping` in question here :)
