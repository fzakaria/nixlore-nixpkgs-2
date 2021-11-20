From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jemalloc: ensure 16-byte alignment for allocations
Date: Sat, 20 Nov 2021 23:13:30 +0000
Message-ID: <146817.patch.b691cf5d438f@nixpkgs.nixlore.dev>
In-Reply-To: <146817@nixpkgs.nixlore.dev>
References: <146817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146817/commits/b691cf5d438f3a96a290765c0d8b175e47d73330
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jemalloc/common.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/jemalloc/common.nix b/pkgs/development/libraries/jemalloc/common.nix
index d5fe07b00f2a..b44c1ff6b222 100644
--- a/pkgs/development/libraries/jemalloc/common.nix
+++ b/pkgs/development/libraries/jemalloc/common.nix
@@ -20,8 +20,11 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  # see the comment on stripPrefix
-  configureFlags = []
+  # force 16-byte alignment for malloc, matching glibc malloc and compilers'
+  # assumptions. see https://reviews.llvm.org/D100879#3144766 and
+  # https://github.com/jemalloc/jemalloc/issues/1533#issuecomment-974697328
+  configureFlags = ["--with-lg-quantum=4"]
+    # see the comment on stripPrefix
     ++ optional stripPrefix "--with-jemalloc-prefix="
     ++ optional disableInitExecTls "--disable-initial-exec-tls"
     # jemalloc is unable to correctly detect transparent hugepage support on
