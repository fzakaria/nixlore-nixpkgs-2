From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 23:09:45 +0000
Message-ID: <107348.rc547550272@nixpkgs.nixlore.dev>
In-Reply-To: <107348.rc547529751@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.rc547529751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547550272
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    libyaml
> +    libmodulemd
> +  ];
> +
> +  patches = stdenv.lib.optionals stdenv.isDarwin [ ./darwin.patch ];
> +
> +  prePatch = ''
> +    # According to #cmake on freenode, libdnf should bundle the FindLibSolv.cmake module

Could you add the link to the comment?

I verified that `${libsolv}` is in `CMAKE_PREFIX_PATH` and tried to move the `FindLibSolv.cmake` inside `libsolv` package to match various paths listed in https://cmake.org/cmake/help/latest/command/find_package.html#search-procedure but still could not make CMake find it, not even in the simplified example:
```nix
with import <nixpkgs> { };
with pkgs;

let
  testSrc = writeText "CMakeLists.txt" ''
    project(libdnf C CXX)
    find_package(LibSolv 0.6.30 REQUIRED COMPONENTS ext)
  '';
in runCommandCC "cmake-find-test" {
    buildInputs = [ cmake libsolv ];
  } ''
    cp ${testSrc} CMakeLists.txt
    cmake .

    touch $out
  ''
```
