From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Sat, 11 Mar 2023 18:02:28 +0000
Message-ID: <216655.c1464967072@nixpkgs.nixlore.dev>
In-Reply-To: <216655@nixpkgs.nixlore.dev>
References: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655#issuecomment-1464967072
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it looks like one issue has been fixed in nixos-unstable.
I needed to add additional dependencies to the hip package variant:
```nix
          pkgs.hipblas
          pkgs.hipsparse
          pkgs.rocrand
```

Then `nix-build release.nix -A ginkgo-project.ginkgo.hip` fails with
```
CMake Error at hip/CMakeLists.txt:90 (hip_add_library):
  Unknown CMake command "hip_add_library".
```

cc @Madouura
