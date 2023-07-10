From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: Fix CMake config
Date: Mon, 10 Jul 2023 15:11:22 +0000
Message-ID: <242657.rc1258416515@nixpkgs.nixlore.dev>
In-Reply-To: <242657.rc1258411416@nixpkgs.nixlore.dev>
References: <242657@nixpkgs.nixlore.dev> <242657.rc1258411416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242657#discussion_r1258416515
X-GitHub-Login: OPNA2608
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

ACK. I don't like dropping the `pull/xxxx` from the URL, makes it harder to track where that commit actually comes from (GitHub will just say "commit doesn't belong to this repo"). Could add a reference to the PR in question as a comment but meh…

Compromise?
```suggestion
      url = "https://github.com/FluidSynth/fluidsynth/pull/1261/commits/03cd38dd909fc24aa39553d869afbb4024416de8.patch";
```
