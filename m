From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Fri, 13 Jan 2023 14:43:10 +0000
Message-ID: <176140.c1381955858@nixpkgs.nixlore.dev>
In-Reply-To: <176140@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#issuecomment-1381955858
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it didn't build anymore, and I had to add some CMake stuff.

`tinyxml-2`
```
cmakeFlags = [
  # the cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR correctly
  # (setting it to an absolute path causes include files to go to $out/$out/include,
  #  because the absolute path is interpreted with root at $out).
  "-DCMAKE_INSTALL_INCLUDEDIR=include"
  "-DCMAKE_INSTALL_LIBDIR=lib"
];
```

`vvvvvv`
```
NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL2_mixer}/include/SDL2";
```
