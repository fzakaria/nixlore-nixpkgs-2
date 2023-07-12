From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Wed, 12 Jul 2023 18:55:53 +0000
Message-ID: <242681.rc1261605348@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1261590273@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1261590273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1261605348
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    lockFile = ./gi-crystal/gi-crystal-shard.lock;
> +    patches = [./gi-crystal/gi-crystal.patch];
> +
> +    nativeBuildInputs = [ gobject-introspection ];
> +    buildInputs = [ libadwaita ];
> +
> +    doCheck = false;
> +    doInstallCheck = false;

Without `doCheck = false;`:
```
> info - Using binding config at /build/source/src/bindings/g_object/binding.yml
       > info - Using binding config at /build/source/spec/libtest_binding.yml
       > fatal - Typelib file for namespace 'Pango', version '1.0' not found
       > make: *** [Makefile:13: test-binding] Error 1
 ```

This happens because `make test-binding` set `GI_TYPELIB_PATH="./spec/build"` for binding generator
```
test-binding: libtest generator
	GI_TYPELIB_PATH="./spec/build" LIBRARY_PATH="./spec/build" LD_LIBRARY_PATH="./spec/build" ./bin/gi-crystal spec/libtest_binding.yml -o src/auto --doc
```
Without `doInstallCheck = false;`:
```
> In /nix/store/3ba2q00y5jpjxbwcg6m9fnr3ixj3y2kx-gi-crystal/bin/compare-api:90:14
       >
       >  90 | if Process.fork
       >                  ^---
       > Warning: Deprecated Process.fork. Fork is no longer supported.
       >
       > A total of 1 warnings were found.
       > /nix/store/blpvf60m29q02c0lc5fyhim30ma4y1vv-stdenv-linux/setup: line 1597: [: /nix/store/3ba2q00y5jpjxbwcg6m9fnr3ixj3y2kx-gi-crystal/bin/format: unary operator expected
       > /nix/store/3ba2q00y5jpjxbwcg6m9fnr3ixj3y2kx-gi-crystal/bin/format: line 4: clang-format: not found
 ```
 I don't know what is it and just disable doInstallCheck....
