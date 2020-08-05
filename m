From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Wed, 05 Aug 2020 15:18:24 +0000
Message-ID: <93457.rc465805111@nixpkgs.nixlore.dev>
In-Reply-To: <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.patch.fb6d63f3fdd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r465805111
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor/profiles.nix b/nixos/modules/security/apparmor/profiles.nix
> @@ -0,0 +1,335 @@
> [...]
> +     #include ${pkgs.apparmor-profiles}/etc/apparmor.d/abstractions/base
> +     r ${pkgs.stdenv.cc.libc}/share/locale/**,
> +     r ${pkgs.stdenv.cc.libc}/share/locale.alias,
> +     ${etcRule "localtime"}
> +     r /etc/ld-nix.so.preload,
> +     ${etcRule "ld-nix.so.preload"}
> +     ${lib.concatMapStrings (p: lib.optionalString (p != "") "mr ${p},\n")
> +                            (lib.splitString "\n" etc."ld-nix.so.preload".text)

Currently fails as the ld-nix.so.preload attr may not always be set
