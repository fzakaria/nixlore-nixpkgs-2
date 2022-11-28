From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Mon, 28 Nov 2022 00:34:44 +0000
Message-ID: <201917.rc1033041115@nixpkgs.nixlore.dev>
In-Reply-To: <201917.rc1033036425@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev> <201917.rc1033036425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#discussion_r1033041115
X-GitHub-Login: rhendric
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

Oh, we can! I didn't realize staging would simply borrow unstable's `src` and so wouldn't cause an issue here.
