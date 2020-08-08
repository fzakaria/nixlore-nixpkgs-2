From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Sat, 08 Aug 2020 06:09:52 +0000
Message-ID: <93457.rc467368145@nixpkgs.nixlore.dev>
In-Reply-To: <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r467368145
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor-suid.nix b/nixos/modules/security/apparmor-suid.nix
> @@ -21,29 +21,39 @@ with lib;
> [...]
>          capability setuid,
>          network inet raw,
> 
> -        ${pkgs.stdenv.cc.libc.out}/lib/*.so mr,
> -        ${pkgs.libcap.lib}/lib/libcap.so* mr,
> -        ${pkgs.attr.out}/lib/libattr.so* mr,
> -
> +        ${getLib pkgs.stdenv.cc.cc}/lib/*.so* mr,

This assumes dynamic linking. What if we have static linking?
