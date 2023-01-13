From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: init at 1.3.4.1
Date: Fri, 13 Jan 2023 10:46:52 +0000
Message-ID: <202854.rc1069234761@nixpkgs.nixlore.dev>
In-Reply-To: <202854.rc1052509749@nixpkgs.nixlore.dev>
References: <202854@nixpkgs.nixlore.dev> <202854.rc1052509749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202854#discussion_r1069234761
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-cts/default.nix b/pkgs/tools/graphics/vulkan-cts/default.nix
> @@ -0,0 +1,143 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_BINDIR=bin"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +  ];
> +
> +  postInstall = ''
> +    mv $out $lib

Because CMake installs all the libs by default.
So we get
```
$ ls result-lib/
dr-xr-xr-x     - root root  1 Jan  1970  result-lib
dr-xr-xr-x     - root root  1 Jan  1970 └──  lib
.r--r--r--  24Ki root root  1 Jan  1970    ├──  libGenericCodeGen.a
.r--r--r--  39Ki root root  1 Jan  1970    ├──  libglslang.a
.r--r--r--   852 root root  1 Jan  1970    ├──  libHLSL.a
.r--r--r-- 480Ki root root  1 Jan  1970    ├──  libjsoncpp.a
.r--r--r-- 5.6Mi root root  1 Jan  1970    ├──  libMachineIndependent.a
.r--r--r-- 3.5Ki root root  1 Jan  1970    ├──  libOGLCompiler.a
.r--r--r-- 5.0Ki root root  1 Jan  1970    ├──  libOSDependent.a
.r--r--r-- 236Ki root root  1 Jan  1970    ├──  libSPIRV-Tools-diff.a
.r--r--r-- 163Ki root root  1 Jan  1970    ├──  libSPIRV-Tools-link.a
.r--r--r-- 219Ki root root  1 Jan  1970    ├──  libSPIRV-Tools-lint.a
.r--r--r-- 9.5Mi root root  1 Jan  1970    ├──  libSPIRV-Tools-opt.a
.r--r--r-- 852Ki root root  1 Jan  1970    ├──  libSPIRV-Tools-reduce.a
.r-xr-xr-x 1.6Mi root root  1 Jan  1970    ├──  libSPIRV-Tools-shared.so
.r--r--r-- 2.6Mi root root  1 Jan  1970    ├──  libSPIRV-Tools.a
.r--r--r-- 1.1Mi root root  1 Jan  1970    ├──  libSPIRV.a
.r--r--r-- 390Ki root root  1 Jan  1970    └──  libSPVRemapper.a
```
and

```
$ ls result/
dr-xr-xr-x       - root root  1 Jan  1970  result
dr-xr-xr-x       - root root  1 Jan  1970 ├──  archive-dir
dr-xr-xr-x       - root root  1 Jan  1970 │  └──  vulkan
…
dr-xr-xr-x       - root root  1 Jan  1970 ├──  bin
.r-xr-xr-x     380 root root  1 Jan  1970 │  ├──  deqp-vk
.r-xr-xr-x    50Mi root root  1 Jan  1970 │  └──  deqp-vksc
…
```

I can remove the -lib output and replace the mv if `rm -rf $out` if you prefer that.
