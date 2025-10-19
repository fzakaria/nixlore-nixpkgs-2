From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 14:46:51 +0000
Message-ID: <158513.rc2443346697@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443346697
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1174,13 +1235,26 @@ let
> [...]
>                  name = "unix";
>                  control = "sufficient";
>                  modulePath = "${package}/lib/security/pam_unix.so";
>                  settings = {
>                    nullok = true;
>                    yescrypt = true;
> +                }
> +                // lib.optionalAttrs cfg.pwquality.enable {

You don't need to make the key optional. You can just set `use_authtok = cfg.pwquality.enable;` because `false` keys are not rendered.
