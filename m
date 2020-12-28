From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Mon, 28 Dec 2020 23:12:57 +0000
Message-ID: <107845.rc549514542@nixpkgs.nixlore.dev>
In-Reply-To: <107845.rc549503794@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.rc549503794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r549514542
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openbabel/builder_python_bindings_enabled.sh b/pkgs/development/libraries/openbabel/builder_python_bindings_enabled.sh
> @@ -0,0 +1,30 @@
> [...]
> +cd ob-build
> +cmake -DRUN_SWIG=ON -DPYTHON_BINDINGS=ON -DCMAKE_INSTALL_PREFIX=$out -DLIB_INSTALL_DIR=$out  ..
> +make -j$NIX_BUILD_CORES install
> +patchelf --add-needed $out/libopenbabel.so.7 $out/lib/python$pythonMajorMinor/site-packages/openbabel/_openbabel.so
> +
> +cd $out/bin
> +for file in `ls`; do
> +    patchelf --add-needed $out/libopenbabel.so.7 $file

OK, i grouped things into build stages in the shell script, but i'm still reading about how to use the build phase attributes correctly
