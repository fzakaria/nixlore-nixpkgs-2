From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: Fix CMake config
Date: Mon, 10 Jul 2023 15:18:58 +0000
Message-ID: <242657.rc1258426217@nixpkgs.nixlore.dev>
In-Reply-To: <242657.rc1258411416@nixpkgs.nixlore.dev>
References: <242657@nixpkgs.nixlore.dev> <242657.rc1258411416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242657#discussion_r1258426217
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
> @@ -14,6 +14,16 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fixes bad CMAKE_INSTALL_PREFIX + CMAKE_INSTALL_LIBDIR concatenation for Darwin install name dir
> +    # Remove when PR merged & in release
> +    (fetchpatch {
> +      name = "0001-Fix-incorrect-way-of-turning-CMAKE_INSTALL_LIBDIR-absolute.patch";
> +      url = "https://github.com/FluidSynth/fluidsynth/pull/1261.patch";

Sure, fair enough :)
