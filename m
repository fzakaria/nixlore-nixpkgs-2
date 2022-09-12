From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exaile: 4.1.1 -> 4.1.2
Date: Mon, 12 Sep 2022 03:50:04 +0000
Message-ID: <190870.patch.1dbade400dd7@nixpkgs.nixlore.dev>
In-Reply-To: <190870@nixpkgs.nixlore.dev>
References: <190870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190870/commits/1dbade400dd7c3705298e212b5ce0dd372ced2d8
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/exaile/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
index 5ac4e1cbf4b9..46b1480be382 100644
--- a/pkgs/applications/audio/exaile/default.nix
+++ b/pkgs/applications/audio/exaile/default.nix
@@ -23,20 +23,14 @@
 
 stdenv.mkDerivation rec {
   pname = "exaile";
-  version = "4.1.1";
+  version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "exaile";
     repo = pname;
     rev = version;
-    sha256 = "0s29lm0i4slgaw5l5s9a2zx0b83xac43rnil5cvyi210dxm5s048";
+    sha256 = "sha256-GZyCuPy57NhGwgbLMrRKW5xmc1Udon7WtsrD4upviuQ=";
   };
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/exaile/exaile/pull/751.patch";
-      sha256 = "sha256-jCJh85Z3HQcyS4ntQP5HwYJgM7WNHcWzjf0BdNJitsM=";
-    })
-  ];
 
   nativeBuildInputs = [
     gobject-introspection
@@ -76,7 +70,6 @@ stdenv.mkDerivation rec {
   ++ lib.optional wikipediaSupport webkitgtk;
 
   checkInputs = with python3.pkgs; [
-    mox3
     pytest
   ];
 
