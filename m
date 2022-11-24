From: "Maximilian Marx" <mmarx@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lispPackages_new.*.cl-sat.minisat: add runtime dependency
Date: Thu, 24 Nov 2022 19:46:46 +0000
Message-ID: <202726.patch.084857b8c62d@nixpkgs.nixlore.dev>
In-Reply-To: <202726@nixpkgs.nixlore.dev>
References: <202726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202726/commits/084857b8c62dd5de598c4f43c2e68fb045e32e13
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/ql.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index 683811bcd31f..88dfbddf2654 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -198,6 +198,9 @@ let
       patches = [ ./patches/cl-sat.glucose-binary-from-PATH-if-present.patch ];
 
     };
+    "cl-sat.minisat" = pkg: {
+      propagatedBuildInputs = [ pkgs.minisat ];
+    };
   };
 
   qlpkgs =
