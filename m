From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 21:16:05 +0000
Message-ID: <257525.rc1391715308@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1391674141@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1391674141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1391715308
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -127,13 +180,23 @@ let
> [...]
>                    }
>                }",
>                "/mnt/etc/nixos/configuration.nix",
>            )
>            machine.copy_from_host("${pkgs.writeText "secret" "secret"}", "/mnt/etc/nixos/secret")
>  
> +      ${optionalString clevisTest ''
> +         with subtest("Create the Clevis secret with Tang"):

Good eyes, thanks
