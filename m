From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] tests.cc-multilib: put error on separate line
Date: Fri, 05 May 2023 20:37:44 +0000
Message-ID: <230187.patch.b2a043143b4a@nixpkgs.nixlore.dev>
In-Reply-To: <230187@nixpkgs.nixlore.dev>
References: <230187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230187/commits/b2a043143b4a26d8366c4b6017f0244393cbddc8
X-GitHub-Login: selmison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cc-wrapper/multilib.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/test/cc-wrapper/multilib.nix b/pkgs/test/cc-wrapper/multilib.nix
index 828ad67f6c87..a26880681f22 100644
--- a/pkgs/test/cc-wrapper/multilib.nix
+++ b/pkgs/test/cc-wrapper/multilib.nix
@@ -10,23 +10,23 @@ stdenv.mkDerivation {
     NIX_DEBUG=1 $CC -v
     NIX_DEBUG=1 $CXX -v
 
-    printf "checking whether compiler builds valid C binaries... " >&2
+    printf "checking whether compiler builds valid C binaries...\n " >&2
     $CC -o cc-check ${./cc-main.c}
     ./cc-check
 
-    printf "checking whether compiler builds valid 32bit C binaries... " >&2
+    printf "checking whether compiler builds valid 32bit C binaries...\n " >&2
     $CC -m32 -o c32-check ${./cc-main.c}
     ./c32-check
 
-    printf "checking whether compiler builds valid 64bit C binaries... " >&2
+    printf "checking whether compiler builds valid 64bit C binaries...\n " >&2
     $CC -m64 -o c64-check ${./cc-main.c}
     ./c64-check
 
-    printf "checking whether compiler builds valid 32bit C++ binaries... " >&2
+    printf "checking whether compiler builds valid 32bit C++ binaries...\n " >&2
     $CXX -m32 -o cxx32-check ${./cxx-main.cc}
     ./cxx32-check
 
-    printf "checking whether compiler builds valid 64bit C++ binaries... " >&2
+    printf "checking whether compiler builds valid 64bit C++ binaries...\n " >&2
     $CXX -m64 -o cxx64-check ${./cxx-main.cc}
     ./cxx64-check
 
