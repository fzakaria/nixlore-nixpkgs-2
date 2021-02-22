From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] ammonite_3_00: init ammonite for Dotty
Date: Mon, 22 Feb 2021 01:08:30 +0000
Message-ID: <113967.patch.a75f6466c74d@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/a75f6466c74deda43379ffdf1a63fc1379ea1fc7
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4efb00ec735a..e60a9fa18f9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -895,7 +895,9 @@ in
     ammonite_2_12
     ammonite_2_13;
   ammonite = if scala == scala_2_12 then ammonite_2_12 else ammonite_2_13;
-
+  inherit (callPackages ../development/tools/ammonite/3.nix {})
+    ammonite_3_00;
+    
   amp = callPackage ../applications/editors/amp {};
 
   ams = callPackage ../applications/audio/ams {};
