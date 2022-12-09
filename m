From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: fix build on darwin
Date: Fri, 09 Dec 2022 09:22:10 +0000
Message-ID: <205243.rc1044246166@nixpkgs.nixlore.dev>
In-Reply-To: <205243.rc1044240459@nixpkgs.nixlore.dev>
References: <205243@nixpkgs.nixlore.dev> <205243.rc1044240459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205243#discussion_r1044246166
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-7SuM7a8IIecAJ83QvJfUba/wArAEXywqL2HwVbeG8H4=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "CMAKE_INSTALL_NAME_DIR" "_"

Currently, fluidsynth fails to launch with
```
dyld[51633]: Library not loaded: /nix/store/q58wr28p636qmi87agcl790b2zfk4qs0-fluidsynth-2.3.0//nix/store/q58wr28p636qmi87agcl790b2zfk4qs0-fluidsynth-2.3.0/lib/libfluidsynth.3.dylib
  Referenced from: <no uuid> /nix/store/q58wr28p636qmi87agcl790b2zfk4qs0-fluidsynth-2.3.0/bin/fluidsynth
  Reason: tried: '/nix/store/q58wr28p636qmi87agcl790b2zfk4qs0-fluidsynth-2.3.0//nix/store/q58wr28p636qmi87agcl790b2zfk4qs0-fluidsynth-2.3.0/lib/libfluidsynth.3.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/q58wr28p636qmi87agcl790b2zfk4qs0-fluidsynth-2.3.0//nix/store/q58wr28p636qmi87agcl790b2zfk4qs0-fluidsynth-2.3.0/lib/libfluidsynth.3.dylib' (no such file), '/nix/store/q58wr28p636qmi87agcl790b2zfk4qs0-fluidsynth-2.3.0//nix/store/q58wr28p636qmi87agcl790b2zfk4qs0-fluidsynth-2.3.0/lib/libfluidsynth.3.dylib' (no such file), '/usr/local/lib/libfluidsynth.3.dylib' (no such file), '/usr/lib/libfluidsynth.3.dylib' (no such file, not in dyld cache)
[1]    51633 abort      result/bin/fluidsynth
```
This is because in [CMakeLists.txt](https://github.com/FluidSynth/fluidsynth/blob/56dbf03a49ce981feaa5555f737da6a11c07d9c5/CMakeLists.txt#L366-L367), `CMAKE_INSTALL_NAME_DIR` is reset (to a wrong value) on Darwin. Replacing `CMAKE_INSTALL_NAME_DIR` with any dummy string fixes the build.
