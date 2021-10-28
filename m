From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp_4: init at 4.0.1
Date: Thu, 28 Oct 2021 23:10:54 +0000
Message-ID: <137707.c954290114@nixpkgs.nixlore.dev>
In-Reply-To: <137707@nixpkgs.nixlore.dev>
References: <137707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137707#issuecomment-954290114
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> What attribute did you try to nix-build to get this error?

nixpkgs-review


```
$ nix-env --option system x86_64-linux -f /home/jon/.cache/nixpkgs-review/pr-137707-1/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package added:
arrow-cpp_4 (init at 4.0.1)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/jon/.cache/nixpkgs-review/pr-137707-1/build.nix
error: builder for '/nix/store/ymsl3sq6x9z2jy7vyfrjg5vph9y5rkgk-arrow-cpp-4.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >   /nix/store/m33sn6h5kgfbk3z4avwmgxam1dny07i0-cmake-3.21.2/share/cmake-3.21/Modules/CMakeFindDependencyMacro.cmake:47 (find_package)
       >   /nix/store/pqw4n75kz23qgi11nims4l0yqvdkjlhg-thrift-0.15.0/lib/cmake/thrift/ThriftConfig.cmake:80 (find_dependency)
       >   cmake_modules/ThirdpartyToolchain.cmake:234 (find_package)
       >   cmake_modules/ThirdpartyToolchain.cmake:1319 (resolve_dependency)
       >   CMakeLists.txt:506 (include)
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/apache-arrow-4.0.1/cpp/build/CMakeFiles/CMakeOutput.log".
       > See also "/build/apache-arrow-4.0.1/cpp/build/CMakeFiles/CMakeError.log".
       For full logs, run 'nix log /nix/store/ymsl3sq6x9z2jy7vyfrjg5vph9y5rkgk-arrow-cpp-4.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/08cgpkcbkw91y6aarlqa36zq1pgyi9r3-review-shell.drv' failed to build
```
