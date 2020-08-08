From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Sat, 08 Aug 2020 14:16:21 +0000
Message-ID: <93457.rc467469266@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc467368145@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc467368145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r467469266
X-GitHub-Login: bqv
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

Then this path wouldn't be relevant or exist, so the rule is harmless anyway, no?
