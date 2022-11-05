From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: migrate to wxGTK32
Date: Sat, 05 Nov 2022 13:15:17 +0000
Message-ID: <199623.rc1014634429@nixpkgs.nixlore.dev>
In-Reply-To: <199623.rc1014573860@nixpkgs.nixlore.dev>
References: <199623@nixpkgs.nixlore.dev> <199623.rc1014573860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199623#discussion_r1014634429
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -165,6 +173,14 @@ stdenv.mkDerivation rec {
>    ++ optional (debug) valgrind
>    ;
>  
> +  postInstall = optionalString stdenv.isDarwin ''

On macOS, KiCad binaries are bundled to `$out/*.app/Contents/MacOS/*` (e.g. `$out/KiCad.app/Contents/MacOS/kicad`). The `postInstall` in `kicad.base`

1. moves `$out/*.app` to `$out/Applications/*.app`, so that `nix-darwin` users would have `KiCad` in their Launchpad;
2. wraps `$out/Applications/*.app/Contents/MacOS/*` to `$out/bin/*`, allowing terminal access and making it compatible with `kicad`.
