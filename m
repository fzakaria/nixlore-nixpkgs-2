From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] eclipses.plugins.sonarlint: init at 7.0.0.37874
Date: Sun, 02 Jan 2022 19:15:51 +0000
Message-ID: <153244.patch.5055f40314b0@nixpkgs.nixlore.dev>
In-Reply-To: <153244@nixpkgs.nixlore.dev>
References: <153244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153244/commits/5055f40314b0a8c94017c589cfa5d5fae66f2d2b
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/plugins.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index 71255aca6b5f..aa917f99a328 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -647,6 +647,29 @@ rec {
     };
   };
 
+  sonarlint = buildEclipseUpdateSite rec {
+    name = "sonarlint-${version}";
+    version = "7.0.0.37874";
+
+    src = fetchzip {
+      stripRoot = false;
+      url = "https://binaries.sonarsource.com/SonarLint-for-Eclipse/releases/org.sonarlint.eclipse.site-${version}.zip";
+      sha256 = "sha256:193k30452200ps85wplgpc1x61fknh6xh165ryq7chl48g6f1ajz";
+      postFetch = ''
+        #update site includes source, which we don't care about
+        cd $out
+        find . -name \*source_\* -exec rm -v {} \;
+      '';
+    };
+
+    meta = with lib; {
+      homepage = "https://github.com/SonarSource/sonarlint-eclipse";
+      description = "SonarLint is a Free and Open Source IDE extension that identifies and helps you fix quality and security issues as you code";
+      license = licenses.lgpl3;
+      platforms = platforms.all;
+    };
+  };
+
   spotbugs = buildEclipseUpdateSite rec {
     name = "spotbugs-${version}";
     version = "3.1.11";
