From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Mon, 02 May 2022 09:34:43 +0000
Message-ID: <169729.c1114666649@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1114666649
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woah, `intel-graphics-compiler` had 
```
  includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@/igc
  libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
```
in their `IGC/AdaptorOCL/igc-opencl.pc.in`.

This produces a pkgconfig of e.g.
```
  includedir=${prefix}//nix/store/xvanybv9lfxc24hmqgbp43g52j5j6q68-intel-graphics-compiler-1.0.11061/include/igc
  libdir=${exec_prefix}//nix/store/xvanybv9lfxc24hmqgbp43g52j5j6q68-intel-graphics-compiler-1.0.11061/lib
```

So we need to patch with something like
```
substituteInPlace ./IGC/AdaptorOCL/igc-opencl.pc.in \
  --replace '/@CMAKE_INSTALL_INCLUDEDIR@' "/include" \
  --replace '/@CMAKE_INSTALL_LIBDIR@' "/lib"
```

Another case for https://github.com/NixOS/nixpkgs/issues/144170
