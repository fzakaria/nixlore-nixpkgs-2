From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchis-theme: 2022-10-19 -> 2023-02-26
Date: Sat, 14 Jan 2023 17:39:47 +0000
Message-ID: <210734.rc1070356505@nixpkgs.nixlore.dev>
In-Reply-To: <210734.patch.b4ff692b80a0@nixpkgs.nixlore.dev>
References: <210734@nixpkgs.nixlore.dev> <210734.patch.b4ff692b80a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210734#discussion_r1070356505
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/orchis-theme/default.nix b/pkgs/data/themes/orchis-theme/default.nix
> @@ -6,29 +6,33 @@
> [...]
>  let
> -  validTweaks = [ "solid" "compact" "black" "primary" ];
> -  unknownTweaks = lib.subtractLists validTweaks tweaks;
> +  pname = "orchis-theme";
> +
> +  validTweaks = [ "solid" "compact" "black" "primary" "macos" "submenu" "nord" "dracula" ];
> +
> +  nordOrBlack = with builtins; lib.assertMsg (!(elem "nord" tweaks) || !(elem "dracula" tweaks)) ''

This should probably  be `nordOrDracula`? Furthermore, this might be a bit misleading because the logical operation is an exclusive or (xor).
