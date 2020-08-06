From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Thu, 06 Aug 2020 10:24:40 +0000
Message-ID: <93457.rc466316026@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc465805111@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc465805111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r466316026
X-GitHub-Login: ju1m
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

@bqv: oops... thanks for the feedback! I've now moved those rules in `config.malloc` guarded by the correct check. An other option would be to keep those rules in the `apparmor/profiles.nix` and test if `etc."ld-nix.so.preload"` exists as done in `etcRule`, but moving to `config.malloc` avoids parsing `etc."ld-nix.so.preload".text`.
