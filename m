From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate-libcds: init at 1.0.0
Date: Tue, 09 Nov 2021 17:47:00 +0000
Message-ID: <145157.rc745863619@nixpkgs.nixlore.dev>
In-Reply-To: <145157.rc745844711@nixpkgs.nixlore.dev>
References: <145157@nixpkgs.nixlore.dev> <145157.rc745844711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145157#discussion_r745863619
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stargate-libcds/default.nix b/pkgs/development/libraries/stargate-libcds/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "C data structure library";
> +    homepage = "https://github.com/stargateaudio/libcds";
> +    maintainers = with maintainers; [ yuu ];
> +    license = licenses.lgpl3Only;
> +    platforms = platforms.linux;

They don't seem to be stuck for me
Despite saying error, `error: attribute 'tests' in selection path 'libcds.passthru.tests' not found` is more like a warning that gets ignored

This is the error I'm seeing on aarch64-linux build, I'm not familiar enough with gcc to know what's going on
```
# Compile the shared library
gcc \
    -Wall -fPIC -O2 -mfpmath=sse -mssse3 -shared \
    src/bytestr.c src/fast-sll.c src/hashtable/hash.c src/hashtable/entry.c src/hashtable/bucket.c src/queue.c src/list.c src/dl-list.c src/hashtable.c src/objectstore.c -Iinclude -o libcds.so
gcc: error: unrecognized command line option '-mfpmath=sse'
gcc: error: unrecognized command line option '-mssse3'
make: *** [Makefile:151: shared] Error 1
```
x86_64-darwin failed with a different error ([github actions](https://github.com/figsoda/nixpkgs-test/runs/4154835581)):
```
build flags: SHELL=/nix/store/vm564n0g8k6pkiwqb31x1dw1y02h2mak-bash-5.1-p8/bin/bash
# Compile the shared library
clang \
    -Wall -fPIC -O2 -mfpmath=sse -mssse3 -shared \
    src/objectstore.c src/bytestr.c src/list.c src/fast-sll.c src/dl-list.c src/queue.c src/hashtable.c src/hashtable/hash.c src/hashtable/bucket.c src/hashtable/entry.c -Iinclude -o libcds.so
src/list.c:2:10: fatal error: 'malloc.h' file not found
#include <malloc.h>
         ^~~~~~~~~~
1 error generated.
src/hashtable/bucket.c:1:10: fatal error: 'malloc.h' file not found
#include <malloc.h>
         ^~~~~~~~~~
1 error generated.
src/hashtable/entry.c:1:10: fatal error: 'malloc.h' file not found
#include <malloc.h>
         ^~~~~~~~~~
1 error generated.
make: *** [Makefile:151: shared] Error 1
```
