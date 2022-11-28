From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Mon, 28 Nov 2022 00:09:58 +0000
Message-ID: <201917.rc1033036425@nixpkgs.nixlore.dev>
In-Reply-To: <201917.patch.729486a6670f@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev> <201917.patch.729486a6670f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#discussion_r1033036425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
> @@ -186,7 +186,7 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
>    passthru = {
>      inherit pkgArches;
>      tests = { inherit (nixosTests) wine; };
> -  };
> +  } // (if src ? updateScript then { inherit (src) updateScript; } else {});

Can we make this unconditional?
