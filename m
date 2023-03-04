From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 21.09.20 -> 22.12.21
Date: Sat, 04 Mar 2023 02:18:42 +0000
Message-ID: <219398.rc1125222842@nixpkgs.nixlore.dev>
In-Reply-To: <219398.rc1125115517@nixpkgs.nixlore.dev>
References: <219398@nixpkgs.nixlore.dev> <219398.rc1125115517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219398#discussion_r1125222842
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -45,14 +48,12 @@ mkDerivation rec {
>      qtwebsockets
>      qtquickcontrols2
>      qtgraphicaleffects
> +    fftw
>    ];
>  
>    env.NIX_CFLAGS_COMPILE = "-I${mlt.dev}/include/mlt++ -I${mlt.dev}/include/mlt";

Omitting this causes the build to fail
```
error: builder for '/nix/store/15qln57gip1vlnakkiyg1pdpavvz1n7j-shotcut-22.12.21.drv' failed with exit code 1;
       last 10 log lines:
       > --   No package 'fftw' found
       > CMake Error at /nix/store/l341npqn3j8pwqq1nqgj5cqhnfbzhphd-cmake-3.25.1/share/cmake-3.25/Modules/FindPkgConfig.cmake:607 (message):
       >   A required package was not found
       > Call Stack (most recent call first):
       >   /nix/store/l341npqn3j8pwqq1nqgj5cqhnfbzhphd-cmake-3.25.1/share/cmake-3.25/Modules/FindPkgConfig.cmake:829 (_pkg_check_modules_internal)
       >   CMakeLists.txt:49 (pkg_check_modules)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/15qln57gip1vlnakkiyg1pdpavvz1n7j-shotcut-22.12.21.drv'.
```
