From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 00:54:28 +0000
Message-ID: <234615.rc1227392100@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.0e6827ed9c09@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.0e6827ed9c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227392100
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -229,40 +229,15 @@ in
> [...]
> -
> -      customDconfDb = pkgs.stdenv.mkDerivation {
> -        name = "gdm-dconf-db";
> -        buildCommand = ''
> -          ${pkgs.dconf}/bin/dconf compile $out ${customDconf}/dconf
> -        '';
> +    programs.dconf.profiles.gdm.databases = [ "${gdm}/share/gdm/greeter-dconf-defaults" ]
> +      ++ lib.optionals cfg.gdm.autoSuspend [{

Also it should come before `greeter-dconf-defaults`.
