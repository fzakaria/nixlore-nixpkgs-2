From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expat: Fix cmake config files
Date: Fri, 02 Jul 2021 14:50:09 +0000
Message-ID: <128997.c873056340@nixpkgs.nixlore.dev>
In-Reply-To: <128997@nixpkgs.nixlore.dev>
References: <128997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128997#issuecomment-873056340
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current problem is that expat's CMake files and headers get installed to a different prefix (`/nix/store/*<hash-abc>-expat-2.4.1-dev*/{include,lib/cmake}`) than the library files (`/nix/store/*<hash-def>-expat-2.4.1*/lib/libexpat.so.<etc>`).  When CMake walks up the file tree from the location of the CMake files to get the `_IMPORT_PREFIX`, it's still under the `dev` prefix. That's the correct prefix for the include directory, but not for the library. As reported in #127522 this then causes opencolorio 2.x to FTBFS because the path `/nix/store/*<hash-abc>-expat-2.4.1-dev*/lib/libexpat.so.<etc>` that the expat CMake module returned doesn't exist.
