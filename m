From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashlink: init at 1.11
Date: Tue, 21 Jun 2022 21:53:25 +0000
Message-ID: <168289.c1162403416@nixpkgs.nixlore.dev>
In-Reply-To: <168289@nixpkgs.nixlore.dev>
References: <168289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168289#issuecomment-1162403416
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/HeapsIO/heaps/issues/939#issuecomment-1162400706. Related nixy snippets to incorporate in this PR (actually againsh hashlink 1.12):

hashlink.patch:
```
*** a/Makefile  1970-01-01 01:00:01.000000000 +0100
--- b/Makefile  2022-06-21 23:36:10.023460654 +0200
*************** endif
*** 109,110 ****
--- 109,111 ----
  LIBOPENAL = -lopenal
+ LIBOPENGL = -lGL
  RELEASE_NAME = linux
```
diff for `default.nix` (`pcre` needed for hashlink 1.12):
```
-  buildInputs = [ libpng libjpeg_turbo libvorbis openal SDL2 mbedtls libuv libGLU pcre sqlite ];
+  buildInputs = [ libpng libjpeg_turbo libvorbis openal SDL2 mbedtls libuv libGL libGLU pcre sqlite ];
+
+  patches = [ ./hashlink.patch ];
```
