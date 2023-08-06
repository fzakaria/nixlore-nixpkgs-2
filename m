From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/patchelf hook: filter any RPATHs outside $NIX_STORE
Date: Sun, 06 Aug 2023 07:50:11 +0000
Message-ID: <247478.patch.4a90b28de868@nixpkgs.nixlore.dev>
In-Reply-To: <247478@nixpkgs.nixlore.dev>
References: <247478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247478/commits/4a90b28de868ba8cf4f7e46b057106d9e07f3064
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't imagine any use case for keeping such RPATHs by default,
and at least our sandboxed builds on Linux would complain:
 RPATH of binary /nix/store/FOO contains a forbidden reference to /build/

It's not rare that invidual nix expressions had to work around such
unwanted references to build dirs, e.g. see commit 3af97fc9ee or
lots of "-DCMAKE_SKIP_BUILD_RPATH=ON" (and probably more I've missed)
---
 pkgs/development/tools/misc/patchelf/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
index 8f010a3f4d0b..15eebb6020e2 100644
--- a/pkgs/development/tools/misc/patchelf/setup-hook.sh
+++ b/pkgs/development/tools/misc/patchelf/setup-hook.sh
@@ -15,6 +15,6 @@ patchELF() {
         if [[ "$i" =~ .build-id ]]; then continue; fi
         if ! isELF "$i"; then continue; fi
         echo "shrinking $i"
-        patchelf --shrink-rpath "$i" || true
+        patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" "$i" || true
     done < <(find "$dir" -type f -print0)
 }
