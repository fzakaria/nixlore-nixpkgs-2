From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] edUnstable: init at 1.20-pre2
Date: Sat, 29 Jul 2023 10:58:23 +0000
Message-ID: <246030.patch.32b0309a8e2a@nixpkgs.nixlore.dev>
In-Reply-To: <246030@nixpkgs.nixlore.dev>
References: <246030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246030/commits/32b0309a8e2abe3c8e4ea95b239fddb24f84756d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ed/default.nix |  1 +
 pkgs/applications/editors/ed/sources.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix          |  2 +-
 3 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/ed/default.nix b/pkgs/applications/editors/ed/default.nix
index cf27d772596f..c1f99de71057 100644
--- a/pkgs/applications/editors/ed/default.nix
+++ b/pkgs/applications/editors/ed/default.nix
@@ -10,4 +10,5 @@ lib.makeScope pkgs.newScope (self:
     };
 
     ed = callPackage (self.sources.ed) { };
+    edUnstable = callPackage (self.sources.edUnstable) { };
   })
diff --git a/pkgs/applications/editors/ed/sources.nix b/pkgs/applications/editors/ed/sources.nix
index 5d3535a834dc..5cb750183053 100644
--- a/pkgs/applications/editors/ed/sources.nix
+++ b/pkgs/applications/editors/ed/sources.nix
@@ -31,4 +31,15 @@ in
   in import ./generic.nix {
     inherit pname version src meta;
   };
+
+  edUnstable = let
+    pname = "ed";
+    version = "1.20-pre2";
+    src = fetchurl {
+      url = "http://download.savannah.gnu.org/releases/ed/ed-${version}.tar.lz";
+      hash = "sha256-bHTDeMhVNNo3qqDNoBNaBA+DHDa4WJpfQNcTvAUPgsY=";
+    };
+  in import ./generic.nix {
+    inherit pname version src meta;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2606a48065dc..8429fc2fbecb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30924,7 +30924,7 @@ with pkgs;
   ecs-agent = callPackage ../applications/virtualization/ecs-agent { };
 
   inherit (recurseIntoAttrs (callPackage ../applications/editors/ed { }))
-    ed;
+    ed edUnstable;
 
   edbrowse = callPackage ../applications/editors/edbrowse { };
 
