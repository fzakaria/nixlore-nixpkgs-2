From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lispPackages_new.sbclPackages.png: fix build
Date: Fri, 25 Nov 2022 20:14:27 +0000
Message-ID: <202904.patch.30221cd98aa9@nixpkgs.nixlore.dev>
In-Reply-To: <202904@nixpkgs.nixlore.dev>
References: <202904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202904/commits/30221cd98aa912d86ecb8553ee651bebad84fe58
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/ql.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index 447933b04151..383571cd737a 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -174,6 +174,10 @@ let
     osicat = pkg: {
       LD_LIBRARY_PATH = "${pkg}/posix/";
     };
+    png = pkg: {
+      nativeBuildInputs = [ pkgs.libpng ];
+      nativeLibs = [ pkgs.libpng ];
+    };
     pzmq = pkg: {
       nativeBuildInputs = [ pkgs.zeromq ];
       nativeLibs = [ pkgs.zeromq ];
