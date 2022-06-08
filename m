From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Wed, 08 Jun 2022 05:15:41 +0000
Message-ID: <170953.rc891926294@nixpkgs.nixlore.dev>
In-Reply-To: <170953.patch.7757aef5b01c@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.patch.7757aef5b01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r891926294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/libtensorflow.nix b/pkgs/servers/photoprism/libtensorflow.nix
> @@ -0,0 +1,89 @@
> [...]
> +    let
> +      rpath = lib.makeLibraryPath [ stdenv.cc.libc stdenv.cc.cc.lib ];
> +    in
> +    ''
> +      chmod -R +w lib
> +      patchelf --set-rpath "${rpath}:$out/lib" lib/libtensorflow.so
> +      patchelf --set-rpath "${rpath}" lib/libtensorflow_framework.so
> +    '';

I prefer
```suggestion
  patchPhase = let
    rpath = lib.makeLibraryPath [ stdenv.cc.libc stdenv.cc.cc.lib ];
  in ''
    chmod -R +w lib
    patchelf --set-rpath "${rpath}:$out/lib" lib/libtensorflow.so
    patchelf --set-rpath "${rpath}" lib/libtensorflow_framework.so
  '';
```
but that's up to you.
