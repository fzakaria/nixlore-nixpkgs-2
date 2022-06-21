From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: unbreak on darwin using VTK_VERSIONED_INSTALL
Date: Tue, 21 Jun 2022 15:09:23 +0000
Message-ID: <178291.c1161892326@nixpkgs.nixlore.dev>
In-Reply-To: <178291@nixpkgs.nixlore.dev>
References: <178291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178291#issuecomment-1161892326
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it does indeed break rtabmap:
```
[ 14%] Linking CXX executable ../../bin/rtabmap-extractObject
/nix/store/cz52w8xf3i1d3xvzpzd9abf7rvpl9017-binutils-2.38/bin/ld: cannot find -lvtkGUISupportQt: No such file or directory
[ 14%] Building CXX object corelib/src/CMakeFiles/rtabmap_core.dir/camera/CameraStereoImages.cpp.o
collect2: error: ld returned 1 exit status
make[2]: *** [tools/ExtractObject/CMakeFiles/extractObject.dir/build.make:182: bin/rtabmap-extractObject] Error 1
make[1]: *** [CMakeFiles/Makefile2:960: tools/ExtractObject/CMakeFiles/extractObject.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
