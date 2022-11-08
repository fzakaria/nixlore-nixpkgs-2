From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: cleanup, fix GApps wrapping, add tetrio-plus option
Date: Tue, 08 Nov 2022 18:56:16 +0000
Message-ID: <199948.rc1017006924@nixpkgs.nixlore.dev>
In-Reply-To: <199948.patch.759e3db15c84@nixpkgs.nixlore.dev>
References: <199948@nixpkgs.nixlore.dev> <199948.patch.759e3db15c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199948#discussion_r1017006924
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tetrio-desktop/default.nix b/pkgs/games/tetrio-desktop/default.nix
> @@ -67,6 +69,14 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  postInstall =
> +    let
> +      tetrio-plus = callPackage ./tetrio-plus.nix { };

Could you move `tetrio-plus` to the derivation arguments and have it default to this value?
