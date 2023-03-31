From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.posix:_2.0.0_=E2=86=92_2.0.2?=
Date: Fri, 31 Mar 2023 05:16:05 +0000
Message-ID: <224023.patch.7a9da552fbc5@nixpkgs.nixlore.dev>
In-Reply-To: <224023@nixpkgs.nixlore.dev>
References: <224023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224023/commits/7a9da552fbc512d04d4707bd075a3766f6f2dd26
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/posix/base.nix   | 7 ++++---
 pkgs/development/ocaml-modules/posix/socket.nix | 4 +++-
 pkgs/development/ocaml-modules/posix/time2.nix  | 2 ++
 pkgs/development/ocaml-modules/posix/types.nix  | 5 +++--
 4 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/posix/base.nix b/pkgs/development/ocaml-modules/posix/base.nix
index a6fe690ebcc7..ab78d3737f9f 100644
--- a/pkgs/development/ocaml-modules/posix/base.nix
+++ b/pkgs/development/ocaml-modules/posix/base.nix
@@ -4,16 +4,17 @@
 
 buildDunePackage rec {
   pname = "posix-base";
-  version = "2.0.0";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-posix";
     rev = "v${version}";
-    sha256 = "18px8hfqcfy2lk8105ki3hrxxigs44gs046ba0fqda6wzd0hr82b";
+    hash = "sha256-xxNaPJZdcW+KnT7rYUuC7ZgmHtXTppZG2BOmpKweC/U=";
   };
 
-  useDune2 = true;
+  duneVersion = "3";
+  minimalOCamlVersion = "4.08";
 
   propagatedBuildInputs = [ ctypes integers ];
 
diff --git a/pkgs/development/ocaml-modules/posix/socket.nix b/pkgs/development/ocaml-modules/posix/socket.nix
index 69a469bbeced..c998965a6189 100644
--- a/pkgs/development/ocaml-modules/posix/socket.nix
+++ b/pkgs/development/ocaml-modules/posix/socket.nix
@@ -3,7 +3,9 @@
 buildDunePackage {
   pname = "posix-socket";
 
-  inherit (posix-base) version src useDune2;
+  inherit (posix-base) version src;
+
+  duneVersion = "3";
 
   propagatedBuildInputs = [ posix-base ];
 
diff --git a/pkgs/development/ocaml-modules/posix/time2.nix b/pkgs/development/ocaml-modules/posix/time2.nix
index b4601c162bd1..c82da776b8fc 100644
--- a/pkgs/development/ocaml-modules/posix/time2.nix
+++ b/pkgs/development/ocaml-modules/posix/time2.nix
@@ -5,6 +5,8 @@ buildDunePackage {
 
   inherit (posix-base) version src;
 
+  duneVersion = "3";
+
   propagatedBuildInputs = [ posix-base posix-types unix-errno ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/posix/types.nix b/pkgs/development/ocaml-modules/posix/types.nix
index 2512fe892c13..c346ea86ac76 100644
--- a/pkgs/development/ocaml-modules/posix/types.nix
+++ b/pkgs/development/ocaml-modules/posix/types.nix
@@ -3,9 +3,10 @@
 buildDunePackage {
   pname = "posix-types";
 
-  inherit (posix-base) version src useDune2;
+  inherit (posix-base) version src;
 
-  minimumOCamlVersion = "4.03";
+  minimalOCamlVersion = "4.03";
+  duneVersion = "3";
 
   propagatedBuildInputs = [ posix-base ];
 
