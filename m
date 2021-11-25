From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr4.runtime.cpp: install CMake config files
Date: Thu, 25 Nov 2021 19:19:08 +0000
Message-ID: <147355.c979433302@nixpkgs.nixlore.dev>
In-Reply-To: <147355@nixpkgs.nixlore.dev>
References: <147355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147355#issuecomment-979433302
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @erictapen for taking a look at this PR. The C++ runtime for `antlr` is not part of the `antlr` derivation. It is a `passthru` attribute of the `antlr` derivation (https://nixos.org/manual/nixpkgs/stable/#special-variables). The C++ runtime is part of the `antlr.runtime.cpp` derivation. To see the result of this PR, you need to do something like:
```
find $(nix-build . --attr antlr.runtime.cpp.dev --no-out-link) -name '*.cmake'
/nix/store/4zlbzhp48vj8vv3p36ximb9ss6m07pav-antlr-runtime-cpp-4.8-dev/lib/cmake/antlr4/antlr4-generator-config.cmake
/nix/store/4zlbzhp48vj8vv3p36ximb9ss6m07pav-antlr-runtime-cpp-4.8-dev/lib/cmake/antlr4/antlr4-targets-release.cmake
/nix/store/4zlbzhp48vj8vv3p36ximb9ss6m07pav-antlr-runtime-cpp-4.8-dev/lib/cmake/antlr4/antlr4-targets.cmake
/nix/store/4zlbzhp48vj8vv3p36ximb9ss6m07pav-antlr-runtime-cpp-4.8-dev/lib/cmake/antlr4/antlr4-runtime-config.cmake
/nix/store/4zlbzhp48vj8vv3p36ximb9ss6m07pav-antlr-runtime-cpp-4.8-dev/lib/cmake/antlr4/antlr4-config-version.cmake
```
