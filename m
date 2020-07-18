From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] vivado: reorder src and buildInputs
Date: Sat, 18 Jul 2020 18:58:14 +0000
Message-ID: <93436.patch.ac12b9051054@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/ac12b9051054fdeb743601ae46bbd8a41414a679
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/vivado/default.nix       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index 9d90e2bf38ac..402bff52a396 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -26,14 +26,6 @@ stdenv.mkDerivation rec {
   pname = "vivado";
   version = "2017.2";
 
-  buildInputs = [
-    patchelf
-    procps
-    ncurses5
-    makeWrapper
-    coreutils
-  ];
-
   # requireFile prevents rehashing each time, which saves time during
   # rebuilds.
   src = requireFile rec {
@@ -48,6 +40,14 @@ stdenv.mkDerivation rec {
     sha256 = "06pb4wjz76wlwhhzky9vkyi4aq6775k63c2kw3j9prqdipxqzf9j";
   };
 
+  buildInputs = [
+    patchelf
+    procps
+    ncurses5
+    makeWrapper
+    coreutils
+  ];
+
   postPatch = ''
     patchShebangs xsetup
 
