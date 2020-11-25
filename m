From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmpbf: 1.3.3 -> 1.4.0
Date: Wed, 25 Nov 2020 11:15:50 +0000
Message-ID: <102557.c733643571@nixpkgs.nixlore.dev>
In-Reply-To: <102557@nixpkgs.nixlore.dev>
References: <102557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102557#issuecomment-733643571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102557` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libosmpbf
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/8066mymkd81l3cbz1y9v9w2yrldy37da-v1.4.0.tar.gz
source root is OSM-binary-1.4.0/src
setting SOURCE_DATE_EPOCH to timestamp 1603178210 of file OSM-binary-1.4.0/src/osmformat.proto
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash
protoc --proto_path=. --cpp_out=. fileformat.proto
cp -v fileformat.pb.h ../include/osmpbf/
'fileformat.pb.h' -> '../include/osmpbf/fileformat.pb.h'
clang++ -O3 -Wall -Wextra -pedantic -Wredundant-decls -Wdisabled-optimization -Wctor-dtor-privacy -Wnon-virtual-dtor -Woverloaded-virtual -Wsign-promo -Wno-long-long -fPIC -c -o fileformat.pb.o fileformat.pb.cc
protoc --proto_path=. --cpp_out=. osmformat.proto
cp -v osmformat.pb.h ../include/osmpbf/
'osmformat.pb.h' -> '../include/osmpbf/osmformat.pb.h'
clang++ -O3 -Wall -Wextra -pedantic -Wredundant-decls -Wdisabled-optimization -Wctor-dtor-privacy -Wnon-virtual-dtor -Woverloaded-virtual -Wsign-promo -Wno-long-long -fPIC -c -o osmformat.pb.o osmformat.pb.cc
ar -cr libosmpbf.a fileformat.pb.o osmformat.pb.o
clang++ -shared -Wl,-soname,libosmpbf.so.1 -o libosmpbf.so fileformat.pb.o osmformat.pb.o
ld: unknown option: -soname
clang-7: [0;1;31merror: [0mlinker command failed with exit code 1 (use -v to see invocation)[0m
make: *** [Makefile:22: libosmpbf.so] Error 1
rm fileformat.pb.cc osmformat.pb.cc
```
