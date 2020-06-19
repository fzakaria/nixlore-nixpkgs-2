From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] json-c: 0.13.1 -> 0.14
Date: Fri, 19 Jun 2020 10:58:41 +0000
Message-ID: <90883.c646573558@nixpkgs.nixlore.dev>
In-Reply-To: <90883@nixpkgs.nixlore.dev>
References: <90883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90883#issuecomment-646573558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building zmap with ninja gives us more info:

```
[4/56] Building C object lib/CMakeFiles/zmaplib.dir/pbm.c.o
FAILED: lib/CMakeFiles/zmaplib.dir/pbm.c.o
/nix/store/v1hcd1cswjgd11gan4czq7hada69iqkq-gcc-wrapper-9.3.0/bin/gcc -DJSON -I/nix/store/phl75ffn401sd3zyc4mj8fz4l2p2hmky-json-c-0.14-dev/include/json-c -Ilib -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-all -fwrapv -fPIC --param ssp-buffer-size=1 -O2 -Wall -Wformat=2 -Wno-format-nonliteral -pedantic -fno-strict-aliasing -Wextra -Wfloat-equal -Wundef -Wwrite-strings -Wredundant-decls -Wnested-externs -Wbad-function-cast -Winit-self -Wmissing-noreturn -Wstack-protector /nix/store/phl75ffn401sd3zyc4mj8fz4l2p2hmky-json-c-0.14-dev/include;-I/nix/store/phl75ffn401sd3zyc4mj8fz4l2p2hmky-json-c-0.14-dev/include/json-c -std=gnu99 -O3 -DNDEBUG -MD -MT lib/CMakeFiles/zmaplib.dir/pbm.c.o -MF lib/CMakeFiles/zmaplib.dir/pbm.c.o.d -o lib/CMakeFiles/zmaplib.dir/pbm.c.o   -c lib/pbm.c
/nix/store/bh3r88sv8wckwmfyhjxbqmxcha0hrm8h-binutils-2.31.1/bin/ld: /nix/store/phl75ffn401sd3zyc4mj8fz4l2p2hmky-json-c-0.14-dev/include: file not recognized: Is a directory
collect2: error: ld returned 1 exit status
/bin/sh: -I/nix/store/phl75ffn401sd3zyc4mj8fz4l2p2hmky-json-c-0.14-dev/include/json-c: not found
```

Looks like the Cflags are joined using semicolong for some reason, curiously causing a linking error.

Removing the `-I` flag that was not there in 0.13 fixes the build. I wonder why other distros do not see the issue though:

```patch
diff --git a/pkgs/development/libraries/json-c/default.nix b/pkgs/development/libraries/json-c/default.nix
index 636c913c7d6..2805480588c 100644
--- a/pkgs/development/libraries/json-c/default.nix
+++ b/pkgs/development/libraries/json-c/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  postFixup = ''
+    substituteInPlace "$dev/lib/pkgconfig/json-c.pc" --replace 'Cflags: -I''${includedir}' 'Cflags:'
+  '';
+
   meta = with stdenv.lib; {
     description = "A JSON implementation in C";
     homepage    = "https://github.com/json-c/json-c/wiki";
```
