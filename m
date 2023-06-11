From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: actually build and install the shared libraries version
Date: Sun, 11 Jun 2023 15:30:11 +0000
Message-ID: <237199.rc1225846367@nixpkgs.nixlore.dev>
In-Reply-To: <237199.rc1225841545@nixpkgs.nixlore.dev>
References: <237199@nixpkgs.nixlore.dev> <237199.rc1225841545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237199#discussion_r1225846367
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -64,11 +64,9 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  # Use shared libraries to decrease size
> -  buildFlags = [ "shared" ];
> -
>    makeFlags = [
>      "prefix=$(out)"
> +    "shared=yes"

I also can't test such a change because some of the dependencies for mupdf don't build with isStatic:

```
error: builder for '/nix/store/rb33rri1q5wchsm883n60hzdi8qcpf7l-libglvnd-static-x86_64-unknown-linux-musl-1.6.0.drv' failed with exit code 2;
       last 10 log lines:
       > libtool:   error: cannot build a shared library See the libtool documentation for more information. Fatal configuration error.
       > make[4]: *** [Makefile:524: libGLdispatch.la] Error 1
       > make[4]: Leaving directory '/build/source/src/GLdispatch'
       > make[3]: *** [Makefile:581: all-recursive] Error 1
       > make[3]: Leaving directory '/build/source/src/GLdispatch'
       > make[2]: *** [Makefile:404: all-recursive] Error 1
       > make[2]: Leaving directory '/build/source/src'
       > make[1]: *** [Makefile:498: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:407: all] Error 2
       For full logs, run 'nix log /nix/store/rb33rri1q5wchsm883n60hzdi8qcpf7l-libglvnd-static-x86_64-unknown-linux-musl-1.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/0yzphraa96lh01987bhhjmckfk5vmfzq-libGL-static-x86_64-unknown-linux-musl-1.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fbwvwpbd6r68hwm2njfjy11z3a5znskj-cairo-static-x86_64-unknown-linux-musl-1.16.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nvjl1nm9h3lp5a8vijkc191xbiry2q1a-freeglut-mupdf-static-x86_64-unknown-linux-musl-3.0.0-r13ae6aa2c2f9a7b4266fc2e6116c876237f40477.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z01x171kzrfcg330djz8ch33m307bf7n-mupdf-static-x86_64-unknown-linux-musl-1.22.1.drv' failed to build
```
