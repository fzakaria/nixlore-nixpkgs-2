From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nice-dcv-client: init at 2020.2.1737-1
Date: Mon, 07 Dec 2020 21:51:16 +0000
Message-ID: <103939.rc537859162@nixpkgs.nixlore.dev>
In-Reply-To: <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
References: <103939@nixpkgs.nixlore.dev> <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103939#discussion_r537859162
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/nice-dcv-client/default.nix b/pkgs/applications/networking/remote/nice-dcv-client/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    ln -s ${stdenv.lib.makeLibraryPath [ cairo ]}/libcairo.so.2 $libdir/
> +    ln -s ${stdenv.lib.makeLibraryPath [ epoxy ]}/libepoxy.so.0 $libdir/
> +    ln -s ${stdenv.lib.makeLibraryPath [ pango ]}/libpango-1.0.so.0 $libdir/
> +    ln -s ${stdenv.lib.makeLibraryPath [ pango ]}/libpangocairo-1.0.so.0 $libdir/
> +    ln -s ${stdenv.lib.makeLibraryPath [ gdk-pixbuf ]}/libgdk_pixbuf-2.0.so.0 $libdir/
> +
> +    mv $out/usr/bin/dcvviewer $out/bin/dcvviewer
> +    sed -i "s#basedir=/usr#basedir=$out/usr#" $out/bin/dcvviewer

is `/usr` only in the script or is it also hard coded somewhere else?
