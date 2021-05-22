From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diopser: init at unstable-2021-5-13
Date: Sat, 22 May 2021 14:52:34 +0000
Message-ID: <123931.rc637413088@nixpkgs.nixlore.dev>
In-Reply-To: <123931.patch.8ae4e61907f4@nixpkgs.nixlore.dev>
References: <123931@nixpkgs.nixlore.dev> <123931.patch.8ae4e61907f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123931#discussion_r637413088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/diopser/default.nix b/pkgs/applications/audio/diopser/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    cp -R --no-preserve=mode,ownership ${juce.src} JUCE
> +    sed -i 's@CPMAddPackage("gh:juce-framework/JUCE.*@add_subdirectory(JUCE)@g' CMakeLists.txt
> +    sed -i 's@CPMAddPackage("gh:Naios/function2.*@add_subdirectory(function2)@g' CMakeLists.txt
> +    )'';
> +
> +  postPatch = ''
> +    patchShebangs .
> +  '';

```suggestion
  src = fetchFromGitHub {
    owner = "robbert-vdh";
    repo = pname;
    fetchSubmodules = true;
    rev = "d5fdc92f1caf5a828e071dac99e106e58f06d84d";
    sha256 = "06y1h895yxh44gp4vxzrna59lf7nlfw7aacd3kk4l1g56jhy9pdx";
  };

  postUnpack = ''(
    cd "$sourceRoot"
    cp -R --no-preserve=mode,ownership ${function2.src} function2
    cp -R --no-preserve=mode,ownership ${juce.src} JUCE
    sed -i 's@CPMAddPackage("gh:juce-framework/JUCE.*@add_subdirectory(JUCE)@g' CMakeLists.txt
    sed -i 's@CPMAddPackage("gh:Naios/function2.*@add_subdirectory(function2)@g' CMakeLists.txt
    )'';

  postPatch = ''
    patchShebangs .
  '';

  nativeBuildInputs = [ cmake pkg-config ];

  buildInputs = [
    libjack2 alsaLib freetype libX11 libXrandr libXinerama libXext
    libXcursor
  ];

  cmakeFlags = [
    "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
    "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"
  ];
```
