From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: magma: misc cudaPackages-related cleanup
Date: Tue, 01 Aug 2023 18:23:19 +0000
Message-ID: <246623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246623
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`symlinkJoin` is unused:

https://github.com/NixOS/nixpkgs/blob/82b98eb23fbdc46226bd3cc0b9632a31361d2090/pkgs/development/libraries/science/math/magma/generic.nix#L33

`backendStdenv` will be unused

https://github.com/NixOS/nixpkgs/blob/82b98eb23fbdc46226bd3cc0b9632a31361d2090/pkgs/development/libraries/science/math/magma/generic.nix#L39

because the new CUDA setup hook removes the need for CMake-based projects to specify a C/CXX-compatible NVCC compiler:

https://github.com/NixOS/nixpkgs/blob/82b98eb23fbdc46226bd3cc0b9632a31361d2090/pkgs/development/libraries/science/math/magma/generic.nix#L137-L138

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246623
