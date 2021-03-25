From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Thu, 25 Mar 2021 14:43:34 +0000
Message-ID: <117512.c806876935@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-806876935
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@szhorvat Thank you so much! I'm building a shared library now and also the docs. Is there a big downside to turning on thread-local storage?

Also, `lib/pkgconfig/igraph.pc` contains wrong information:
```
prefix=/nix/store/dybiry1yagfscc5zrv19yjidhgfwxm2a-igraph-0.9.1
exec_prefix=/nix/store/dybiry1yagfscc5zrv19yjidhgfwxm2a-igraph-0.9.1
libdir=${exec_prefix}//nix/store/dybiry1yagfscc5zrv19yjidhgfwxm2a-igraph-0.9.1/lib
includedir=${prefix}//nix/store/dybiry1yagfscc5zrv19yjidhgfwxm2a-igraph-0.9.1/include

Name: libigraph
Description: A library for creating and manipulating graphs
Version: 0.9.1
URL: https://igraph.org
Libs: -L${libdir} -ligraph
Libs.private: -lm -lstdc++ -lxml2 -lz -lgmp -lblas -lcxsparse -lglpk -llapack -larpack
Cflags: -I${includedir}/igraph
```
