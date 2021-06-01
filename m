From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: install desktop file and icon; enable parallel building
Date: Tue, 01 Jun 2021 15:56:47 +0000
Message-ID: <112719.rc643237379@nixpkgs.nixlore.dev>
In-Reply-To: <112719.rc607412366@nixpkgs.nixlore.dev>
References: <112719@nixpkgs.nixlore.dev> <112719.rc607412366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112719#discussion_r643237379
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bzflag/default.nix b/pkgs/games/bzflag/default.nix
> @@ -11,10 +11,20 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-nmRlMwK2V72LX5b+EVCp/4Ch1Tptfoo1E4xrGwIAak0=";
>    };
>  
> +  patches = [ ./bzflag-2.4.20-desktop-file.patch ];

By fail silently I mean whether the build succeeds, not whether the substitution command produces output.  If this attempt to edit the desktop file fails, the build should abort away, like with any other build system.  Otherwise the desktop file will be simply broken.

I realize a PR isn't the place to discuss this, but this also seems to be creating additional work in order to reliably run patched Nixpkgs on a larger scale.  Anyone doing that now has to set up nixpkgs-hammering to avoid unintended patch breakage, rather than being able to rely on build failure?  I don't know anything about nixpkgs-hammering though so please forgive me if I'm missing something.
