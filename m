From: "Dmitriy Mikhaylenko" <dmitriy.m@xunison.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan: fix build
Date: Mon, 28 Nov 2022 11:51:01 +0000
Message-ID: <203445.patch.387f7bccfbfd@nixpkgs.nixlore.dev>
In-Reply-To: <203445@nixpkgs.nixlore.dev>
References: <203445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203445/commits/387f7bccfbfd21752a8a8d92ff27e1ab84c50032
X-GitHub-Login: lejam1798
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/ql.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index 88dfbddf2654..2a3a2f44aae8 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -201,6 +201,9 @@ let
     "cl-sat.minisat" = pkg: {
       propagatedBuildInputs = [ pkgs.minisat ];
     };
+    vk = pkg: {
+      LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [ vulkan-loader.out ];
+    };
   };
 
   qlpkgs =
