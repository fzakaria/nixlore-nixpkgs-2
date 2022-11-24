From: "Maximilian Marx" <mmarx@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lispPackages_new.*.trivial-package-manager: add runtime dependency
Date: Thu, 24 Nov 2022 19:46:44 +0000
Message-ID: <202726.patch.15ccb53cfebe@nixpkgs.nixlore.dev>
In-Reply-To: <202726@nixpkgs.nixlore.dev>
References: <202726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202726/commits/15ccb53cfebe3705afce8c02420afab3ec743ec6
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/ql.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index 07dd90feb302..dea6224527d4 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -190,6 +190,9 @@ let
       nativeBuildInputs = [ pkgs.zeromq ];
       nativeLibs = [ pkgs.zeromq ];
     };
+    trivial-package-manager = pkg: {
+      propagatedBuildInputs = [ pkgs.which ];
+    };
   };
 
   qlpkgs =
