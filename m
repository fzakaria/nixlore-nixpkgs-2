From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 21:15:48 +0000
Message-ID: <107348.rc547510835@nixpkgs.nixlore.dev>
In-Reply-To: <107348.rc547464353@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.rc547464353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547510835
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "enable_testing()" "" \
> +      --replace "add_subdirectory(tests)" ""
> +  '';
> +
> +  configurePhase = ''
> +    cmake . -DCMAKE_INSTALL_PREFIX=$out -DWITH_ZCHUNK=OFF -DWITH_GTKDOC=OFF -DWITH_HTML=OFF -DWITH_BINDINGS=OFF

Hm, If I change it to:
```
 cmakeFlags = [
   "-DCMAKE_INSTALL_PREFIX=$out"
   "-DWITH_GTKDOC=OFF"
   "-DWITH_HTML=OFF"
   "-DWITH_BINDINGS=OFF"
 ] ++ stdenv.lib.optional stdenv.isDarwin [ "-DWITH_ZCHUNK=OFF" ]; 
```

I end up with compile errors like this one:

```
make[2]: *** [dnf/CMakeFiles/microdnf.dir/build.make:314: dnf/CMakeFiles/microdnf.dir/plugins/repoquery/dnf-command-repoquery.c.o] Error 1
/tmp/nix-build-microdnf-3.6.0.drv-9/source/dnf/dnf-main.c:27:10: fatal error: 'libdnf/libdnf.h' file not found
```

Trying to figure out why
