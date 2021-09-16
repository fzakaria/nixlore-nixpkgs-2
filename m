From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Thu, 16 Sep 2021 07:32:46 +0000
Message-ID: <136107.c920660873@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-920660873
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I chose to use clang mainly because `"${pkgsStatic.stdenv.cc.cc.out}/include"` is empty whereas `"${stdenv.cc.cc.out}/include"` isn't. So the easiest way to solve this was to include libc++ instead of relying on the missing include dirs of the static gcc.

gcc's c++ include is fine afaict, it just isn't in $out/include but in a different internal dir when cross-compiling. It still shows up in e.g. `$CC -E -v -`

Not sure why icu has this linking issue, but setting postgresql's NIX_LDFLAGS to `-lstdc++ -lz` when using pkgsStatic and libstdc++ seems to fix the build, so I don't think any llvm-specific overrides are needed there.
