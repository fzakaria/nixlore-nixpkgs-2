From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: Add builtin support for browser source
Date: Sun, 01 Nov 2020 20:39:57 +0000
Message-ID: <99284.c720148152@nixpkgs.nixlore.dev>
In-Reply-To: <99284@nixpkgs.nixlore.dev>
References: <99284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99284#issuecomment-720148152
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~This can be merged in my opinion.~ @Munksgaard Where did you get the version of cef from? Because I couldn't find any recommendation at obs-studio's repository and http://opensource.spotify.com/cefbuilds/index.html#linux64 shows that version 86 would be available. Or is cef also used by other packages? Anyways this would be something for a later pull request.

I took it from the build instructions on the obs-studio wiki: https://github.com/obsproject/obs-studio/wiki/Install-Instructions#linux-build-directions.

Trying to build with cef 86.0.2 causes problems I don't know how to fix:

```

/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: warning: libdrm.so.2, needed by /build/cef/Release/libcef.so, not found (try using -rpath or -rpath-link)
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: warning: libgbm.so.1, needed by /build/cef/Release/libcef.so, not found (try using -rpath or -rpath-link)
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_bo_get_stride'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_bo_get_handle'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_bo_get_height'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_device_destroy'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_create_device'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_bo_destroy'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_bo_import'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_device_is_format_supported'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `drmPrimeHandleToFD'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_bo_get_device'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_device_get_fd'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_bo_create'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: /build/cef/Release/libcef.so: undefined reference to `gbm_bo_get_width'
collect2: error: ld returned 1 exit status
make[2]: *** [plugins/obs-browser/CMakeFiles/obs-browser-page.dir/build.make:150: plugins/obs-browser/obs-browser-page] Error 1
make[1]: *** [CMakeFiles/Makefile2:1381: plugins/obs-browser/CMakeFiles/obs-browser-page.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

I've updated the sha now, and it should compile correctly again. Please take a look when you have time @mohe2015 

Edit: And thank you, once again, for helping me out!
