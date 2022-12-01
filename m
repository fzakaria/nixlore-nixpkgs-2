From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/strings.nix: add meson-related utilities
Date: Thu, 01 Dec 2022 03:26:21 +0000
Message-ID: <201413.rc1036655782@nixpkgs.nixlore.dev>
In-Reply-To: <201413.rc1027371697@nixpkgs.nixlore.dev>
References: <201413@nixpkgs.nixlore.dev> <201413.rc1027371697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201413#discussion_r1036655782
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/muon/default.nix b/pkgs/development/tools/build-managers/muon/default.nix
> @@ -81,14 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildPhase = let
> -    muonFeatureFlag = feature: flag:
> -      "-D${feature}=${if flag then "enabled" else "disabled"}";
> -    muonConditionFlag = condition: flag:
> -      "-D${condition}=${lib.boolToString flag}";
> +    muonBool = lib.mesonBool;
> +    muonEnable = lib.mesonEnable;
> +

I preferred this way because Muon commandline is not compatible with Meson.
