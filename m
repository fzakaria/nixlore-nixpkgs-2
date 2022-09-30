From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: check if NIX_CC exists before using it
Date: Fri, 30 Sep 2022 13:03:58 +0000
Message-ID: <192943.c1263549535@nixpkgs.nixlore.dev>
In-Reply-To: <192943@nixpkgs.nixlore.dev>
References: <192943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192943#issuecomment-1263549535
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this could fix the problem I've just encountered. When I call `cmake` manually, it fails with the following error:
```
CMake Error at /nix/store/366p8r6ja02pv27xrgpafha353rzvglv-cmake-cursesUI-qt5UI-3.24.1/share/cmake-3.24/Modules/Platform/UnixPaths.cmake:51 (if):
  if given arguments:

    "IS_DIRECTORY" "AND" "EXISTS" "/nix-support/orig-libc" "AND" "EXISTS" "/nix-support/orig-libc-dev"

  Unknown arguments specified
Call Stack (most recent call first):
  /nix/store/366p8r6ja02pv27xrgpafha353rzvglv-cmake-cursesUI-qt5UI-3.24.1/share/cmake-3.24/Modules/Platform/Linux.cmake:85 (include)
  /nix/store/366p8r6ja02pv27xrgpafha353rzvglv-cmake-cursesUI-qt5UI-3.24.1/share/cmake-3.24/Modules/CMakeSystemSpecificInformation.cmake:37 (include)
```
Things work when I set `NIX_CC` manually.

I'm not testing this PR due to high number of rebuilds :-(.
