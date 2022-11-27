From: "Maximilian Marx" <mmarx@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] lispPackages_new.*.trivial-package-manager: add runtime dependency
Date: Sun, 27 Nov 2022 13:22:46 +0000
Message-ID: <203258.patch.3c664af4ad18@nixpkgs.nixlore.dev>
In-Reply-To: <203258@nixpkgs.nixlore.dev>
References: <203258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203258/commits/3c664af4ad18ffc20b90bcd5c78bda13e2577f61
X-GitHub-Login: afwlehmann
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
