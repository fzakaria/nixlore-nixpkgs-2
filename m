From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sat, 04 Sep 2021 12:38:42 +0000
Message-ID: <136107.c912967548@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-912967548
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I chose to use clang mainly because `"${pkgsStatic.stdenv.cc.cc.out}/include"` is empty whereas  `"${stdenv.cc.cc.out}/include"` isn't. So the easiest way to solve this was to include libc++ instead of relying on the missing include dirs of the static gcc.

I don't know if this has something to do with https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/gcc/no-sys-dirs.patch
