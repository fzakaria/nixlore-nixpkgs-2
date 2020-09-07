From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blis: init at 0.7.0
Date: Mon, 07 Sep 2020 17:18:33 +0000
Message-ID: <97137.rc484527752@nixpkgs.nixlore.dev>
In-Reply-To: <97137.patch.863724b3f3a4@nixpkgs.nixlore.dev>
References: <97137@nixpkgs.nixlore.dev> <97137.patch.863724b3f3a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97137#discussion_r484527752
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/blis/default.nix b/pkgs/development/libraries/science/math/blis/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ln -s $out/lib/libblis.so.3 $out/lib/libblas.so.3
> +    ln -s $out/lib/libblis.so.3 $out/lib/libcblas.so.3
> +    ln -s $out/lib/libblas.so.3 $out/lib/libblas.so
> +    ln -s $out/lib/libcblas.so.3 $out/lib/libcblas.so
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "BLAS-compatible linear algebra library";

Can we update the alternatives section of the manual to note this as an overlay choice?

https://hydra.nixos.org/build/126593072/download/1/nixpkgs/manual.html#sec-overlays-alternatives
