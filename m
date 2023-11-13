From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 20:34:54 +0000
Message-ID: <257525.rc1391674141@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.3aa4ed098504@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.3aa4ed098504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1391674141
X-GitHub-Login: ElvishJerricco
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

indented one space too far :)
