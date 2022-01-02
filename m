From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] eclipses.plugins.mat: init at 1.9.1
Date: Sun, 02 Jan 2022 19:15:48 +0000
Message-ID: <153244.patch.f30222d205cf@nixpkgs.nixlore.dev>
In-Reply-To: <153244@nixpkgs.nixlore.dev>
References: <153244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153244/commits/f30222d205cf7007df3cbca3f6fb027778207282
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/plugins.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index f662322c4ce6..047c551f726b 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -563,6 +563,25 @@ rec {
     };
   };
 
+  mat = buildEclipseUpdateSite rec {
+    name = "mat-${version}";
+    version = "1.9.1";
+    date = "201908260659";
+
+    src = fetchzip {
+      stripRoot = false;
+      url = "https://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/mat/${version}/MemoryAnalyzer-${version}.${date}.zip";
+      sha256 = "03wjrv9k4c0g0fm0nypmrfl83k3qqk6z9k01qzy2q26a6qiyzlvb";
+    };
+
+    meta = with lib; {
+      homepage = "https://www.eclipse.org/mat/";
+      description = "The Eclipse Memory Analyzer is a fast and feature-rich Java heap analyzer that helps you find memory leaks and reduce memory consumption";
+      license = licenses.epl10;
+      platforms = platforms.all;
+    };
+  };
+
   rustdt = buildEclipseUpdateSite rec {
     name = "rustdt-${version}";
     version = "0.6.2";
