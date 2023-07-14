From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fix cryptoSupport by making libgcrypt-config available
Date: Fri, 14 Jul 2023 19:23:09 +0000
Message-ID: <242920.c1636311020@nixpkgs.nixlore.dev>
In-Reply-To: <242920@nixpkgs.nixlore.dev>
References: <242920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242920#issuecomment-1636311020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fails like the following:

```
libxslt> -- Build files have been written to: /build/libxslt-1.1.37/build
libxslt> cmake: enabled parallel building
libxslt> cmake: enabled parallel installing
libxslt> building
libxslt> build flags: -j96 SHELL=/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/bash
libxslt> [  2%] Building C object CMakeFiles/LibXslt.dir/libxslt/attributes.c.o
libxslt> [  5%] Building C object CMakeFiles/LibXslt.dir/libxslt/attrvt.c.o
libxslt> [  7%] Building C object CMakeFiles/LibXslt.dir/libxslt/extensions.c.o
libxslt> [ 12%] Building C object CMakeFiles/LibXslt.dir/libxslt/extra.c.o
libxslt> [ 12%] Building C object CMakeFiles/LibXslt.dir/libxslt/documents.c.o
libxslt> [ 15%] Building C object CMakeFiles/LibXslt.dir/libxslt/functions.c.o
libxslt> [ 17%] Building C object CMakeFiles/LibXslt.dir/libxslt/imports.c.o
libxslt> [ 20%] Building C object CMakeFiles/LibXslt.dir/libxslt/namespaces.c.o
libxslt> [ 23%] Building C object CMakeFiles/LibXslt.dir/libxslt/numbers.c.o
libxslt> [ 25%] Building C object CMakeFiles/LibXslt.dir/libxslt/keys.c.o
libxslt> [ 28%] Building C object CMakeFiles/LibXslt.dir/libxslt/pattern.c.o
libxslt> [ 30%] Building C object CMakeFiles/LibXslt.dir/libxslt/preproc.c.o
libxslt> [ 33%] Building C object CMakeFiles/LibXslt.dir/libxslt/security.c.o
libxslt> make[2]: *** No rule to make target 'LIBXML2_LIBRARY-NOTFOUND', needed by 'libxslt.so.1.1.35'.  Stop.
libxslt> make[2]: *** Waiting for unfinished jobs....
libxslt> [ 35%] Building C object CMakeFiles/LibXslt.dir/libxslt/templates.c.o
libxslt> [ 38%] Building C object CMakeFiles/LibXslt.dir/libxslt/transform.c.o
libxslt> [ 41%] Building C object CMakeFiles/LibXslt.dir/libxslt/variables.c.o
libxslt> [ 43%] Building C object CMakeFiles/LibXslt.dir/libxslt/xslt.c.o
libxslt> [ 48%] Building C object CMakeFiles/LibXslt.dir/libxslt/xsltlocale.c.o
libxslt> [ 48%] Building C object CMakeFiles/LibXslt.dir/libxslt/xsltutils.c.o
libxslt> make[1]: *** [CMakeFiles/Makefile2:91: CMakeFiles/LibXslt.dir/all] Error 2
libxslt> make: *** [Makefile:166: all] Error 2
```

which I couldn't fix
