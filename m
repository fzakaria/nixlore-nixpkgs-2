From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkcut: 2.1.2 -> 2.1.3
Date: Wed, 09 Dec 2020 20:04:00 +0000
Message-ID: <106433.c742016202@nixpkgs.nixlore.dev>
In-Reply-To: <106433@nixpkgs.nixlore.dev>
References: <106433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106433#issuecomment-742016202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on darwin:
```
FAILED: src/CMakeFiles/SMESH.dir/SMESH/SMESH_MeshEditor.cpp.o
/nix/store/m50xmigjz3j30msh214vs9b7yf8sl9d4-clang-wrapper-7.1.0/bin/clang++ -DCSFDB -DHAVE_CONFIG_H -DLIN -DOCC_CONVERT_SIGNALS -DSMESH_EXPORTS -D_OCC64 -I../ -I../inc -I/nix/store/bic2aq7gqfns55674fksrb21vhzdi5x8-opencascade-oce-0.18.3/OCE.framework/Versions/0.18/Resources/../../../../include/oce -I../boost-1.52.0 -O3 -DNDEBUG -arch x86_64 -fPIC -F/nix/store/m35jpggl5f18yw7a5h3hbaqnw9hl4ya0-apple-framework-OpenGL/Library/Frameworks -MD -MT src/CMakeFiles/SMESH.dir/SMESH/SMESH_MeshEditor.cpp.o -MF src/CMakeFiles/SMESH.dir/SMESH/SMESH_MeshEditor.cpp.o.d -o src/CMakeFiles/SMESH.dir/SMESH/SMESH_MeshEditor.cpp.o -c ../src/SMESH/SMESH_MeshEditor.cpp
../src/SMESH/SMESH_MeshEditor.cpp:6968:22: error: non-constant-expression cannot be narrowed from type 'std::__1::list<const SMDS_MeshNode *, std::__1::allocator<const SMDS_MeshNode *> >::size_type' (aka 'unsigned long') to 'int' in initializer list [-Wc++11-narrowing]
  int nbNodes[]  = { nSide[0].size(), nSide[1].size() };
                     ^~~~~~~~~~~~~~~
../src/SMESH/SMESH_MeshEditor.cpp:6968:22: note: insert an explicit cast to silence this issue
  int nbNodes[]  = { nSide[0].size(), nSide[1].size() };
                     ^~~~~~~~~~~~~~~
                     static_cast<int>( )
../src/SMESH/SMESH_MeshEditor.cpp:6968:39: error: non-constant-expression cannot be narrowed from type 'std::__1::list<const SMDS_MeshNode *, std::__1::allocator<const SMDS_MeshNode *> >::size_type' (aka 'unsigned long') to 'int' in initializer list [-Wc++11-narrowing]
  int nbNodes[]  = { nSide[0].size(), nSide[1].size() };
                                      ^~~~~~~~~~~~~~~
../src/SMESH/SMESH_MeshEditor.cpp:6968:39: note: insert an explicit cast to silence this issue
  int nbNodes[]  = { nSide[0].size(), nSide[1].size() };
                                      ^~~~~~~~~~~~~~~
                                      static_cast<int>( )
2 errors generated.
[65/157] Building CXX object src/CMakeFiles/SMESH.dir/SMESH/SMESH_MesherHelper.cpp.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/gf8zlz8whvc4jlvrjcs1bylmkl3kshf1-smesh-6.7.6.drv' failed with exit code 1
cannot build derivation '/nix/store/mshms86si8b8vwawivga0lw1lvhkk4bw-pythonocc-core-0.18.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/64v56fc0z0jnmbv57hwps8dzfh8pdnrj-python3.8-enamlx-0.4.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m4bnq34jlbg03qp9mqfqq5p7v7ijirb8-inkcut-2.1.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m4bnq34jlbg03qp9mqfqq5p7v7ijirb8-inkcut-2.1.3.drv' failed
```
