From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list cmakeFlags
Date: Mon, 04 Jul 2022 13:10:29 +0000
Message-ID: <180067.c1173803790@nixpkgs.nixlore.dev>
In-Reply-To: <180067@nixpkgs.nixlore.dev>
References: <180067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180067#issuecomment-1173803790
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ gco depcmakestring
Switched to branch 'depcmakestring'
Your branch is up to date with 'origin/depcmakestring'.
$ nix eval ".#pkgsCross.aarch64-multiplatform.h3.cmakeFlags"
[ "-DBUILD_SHARED_LIBS=ON" "-DENABLE_LINTING=OFF" "-DCMAKE_SYSTEM_NAME=Linux" "-DCMAKE_SYSTEM_PROCESSOR=aarch64" "-DCMAKE_HOST_SYSTEM_NAME=Linux" "-DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64" ]
$ nix eval ".#h3.cmakeFlags"
[ "-DBUILD_SHARED_LIBS=ON" "-DENABLE_LINTING=OFF" ]
$ gcm
Switched to branch 'master'
Your branch is up to date with 'upstream/master'.
$ nix eval ".#pkgsCross.aarch64-multiplatform.h3.cmakeFlags"
[ "-DBUILD_SHARED_LIBS=ON" "-DENABLE_LINTING=OFF" "-DCMAKE_SYSTEM_NAME=Linux" "-DCMAKE_SYSTEM_PROCESSOR=aarch64" "-DCMAKE_HOST_SYSTEM_NAME=Linux" "-DCMAKE_HOST_SYSTEM_PROCESSOR=x86_64" ]
$ nix eval ".#h3.cmakeFlags"
[ "-DBUILD_SHARED_LIBS=ON" "-DENABLE_LINTING=OFF" ]
```
