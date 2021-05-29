From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diopser: init at unstable-2021-5-13
Date: Sat, 29 May 2021 01:30:49 +0000
Message-ID: <123931.rc641871259@nixpkgs.nixlore.dev>
In-Reply-To: <123931.patch.8ae4e61907f4@nixpkgs.nixlore.dev>
References: <123931@nixpkgs.nixlore.dev> <123931.patch.8ae4e61907f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123931#discussion_r641871259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/diopser/default.nix b/pkgs/applications/audio/diopser/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  postUnpack = ''(
> +    cd "$sourceRoot"
> +    cp -R --no-preserve=mode,ownership ${function2.src} function2
> +    cp -R --no-preserve=mode,ownership ${juce.src} JUCE
> +    sed -i 's@CPMAddPackage("gh:juce-framework/JUCE.*@add_subdirectory(JUCE)@g' CMakeLists.txt
> +    sed -i 's@CPMAddPackage("gh:Naios/function2.*@add_subdirectory(function2)@g' CMakeLists.txt
> +    patchShebangs .
> +    )'';

```suggestion
  postUnpack = ''
    (
      cd "$sourceRoot"
      cp -r --no-preserve=mode,ownership ${function2.src} function2
      cp -r --no-preserve=mode,ownership ${juce.src} JUCE
      sed -i 's@CPMAddPackage("gh:juce-framework/JUCE.*@add_subdirectory(JUCE)@g' CMakeLists.txt
      sed -i 's@CPMAddPackage("gh:Naios/function2.*@add_subdirectory(function2)@g' CMakeLists.txt
      patchShebangs .
    )
  '';
```
