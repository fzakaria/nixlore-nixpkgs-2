From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 11:26:55 +0000
Message-ID: <158513.rc2443262681@nixpkgs.nixlore.dev>
In-Reply-To: <158513.rc2441505471@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.rc2441505471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443262681
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -202,6 +203,66 @@ let
> [...]
> +              defaultText = lib.literalExpression "config.security.pwquality.pam.enable";
> +              type = lib.types.bool;
> +              description = ''
> +                Enable PAM pwquality system for this service to enforce complex passwords.
> +              '';
> +            };
> +
> +            package = lib.mkOption {

I looked at that but I don't think you can provide it `config` in any way.

E.g. I cant force in `defaultText`

The only non `mkPackageOption pkgs ...` example I found was https://github.com/NixOS/nixpkgs/blob/544961dfcce86422ba200ed9a0b00dd4b1486ec5/nixos/modules/virtualisation/qemu-vm.nix#L1037 and it doesn't show the literal default coming from `config.blah.blah` like I intend it to.

https://search.nixos.org/options?channel=unstable&show=virtualisation.tpm.package&query=tpm.package

I think adjusting `mkPackageOption` to work with defaults referencing other config is out of scope of this PR
