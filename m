From: "Niklaus Giger" <niklaus.giger@member.fsf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix indentation and use nix instead of ShellSession
Date: Thu, 10 Dec 2020 10:36:28 +0000
Message-ID: <106532.patch.1e1beab1117c@nixpkgs.nixlore.dev>
In-Reply-To: <106532@nixpkgs.nixlore.dev>
References: <106532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106532/commits/1e1beab1117ca02fb44ed36eb97a88304c8a9431
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/eclipse.section.md | 76 ++++++++++++------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/doc/builders/packages/eclipse.section.md b/doc/builders/packages/eclipse.section.md
index 1ba5052a344d..6f413cbced07 100644
--- a/doc/builders/packages/eclipse.section.md
+++ b/doc/builders/packages/eclipse.section.md
@@ -33,14 +33,14 @@ running the Eclipse. For example, say you wish to install the latest
 Eclipse Platform with the popular Eclipse Color Theme plugin and also
 allow Eclipse to use more RAM. You could then add
 
-```ShellSession
-  packageOverrides = pkgs: {
-    myEclipse = with pkgs.eclipses; eclipseWithPlugins {
-      eclipse = eclipse-platform;
-      jvmArgs = [ "-Xmx2048m" ];
-      plugins = [ plugins.color-theme ];
-    };
-  }
+```nix
+packageOverrides = pkgs: {
+  myEclipse = with pkgs.eclipses; eclipseWithPlugins {
+    eclipse = eclipse-platform;
+    jvmArgs = [ "-Xmx2048m" ];
+    plugins = [ plugins.color-theme ];
+  };
+}
 ```
 
 to your Nixpkgs configuration (`~/.config/nixpkgs/config.nix`) and
@@ -49,7 +49,7 @@ afterward run Eclipse as usual. It is possible to find out which plugins
 are available for installation using `eclipseWithPlugins` by running
 
 ```ShellSession
-    $ nix-env -f '<nixpkgs>' -qaP -A eclipses.plugins --description
+$ nix-env -f '<nixpkgs>' -qaP -A eclipses.plugins --description
 ```
 
 If there is a need to install plugins that are not available in Nixpkgs
@@ -69,33 +69,33 @@ argument `{ name, srcFeature, srcPlugin }` where `srcFeature` and
 Expanding the previous example with two plugins using the above
 functions we have
 
-```ShellSession
-    packageOverrides = pkgs: {
-      myEclipse = with pkgs.eclipses; eclipseWithPlugins {
-        eclipse = eclipse-platform;
-        jvmArgs = [ "-Xmx2048m" ];
-        plugins = [
-          plugins.color-theme
-          (plugins.buildEclipsePlugin {
-            name = "myplugin1-1.0";
-            srcFeature = fetchurl {
-              url = "http://…/features/myplugin1.jar";
-              sha256 = "123…";
-            };
-            srcPlugin = fetchurl {
-              url = "http://…/plugins/myplugin1.jar";
-              sha256 = "123…";
-            };
-          });
-          (plugins.buildEclipseUpdateSite {
-            name = "myplugin2-1.0";
-            src = fetchurl {
-              stripRoot = false;
-              url = "http://…/myplugin2.zip";
-              sha256 = "123…";
-            };
-          });
-        ];
-      };
-    }
+```nix
+packageOverrides = pkgs: {
+  myEclipse = with pkgs.eclipses; eclipseWithPlugins {
+    eclipse = eclipse-platform;
+    jvmArgs = [ "-Xmx2048m" ];
+    plugins = [
+      plugins.color-theme
+      (plugins.buildEclipsePlugin {
+        name = "myplugin1-1.0";
+        srcFeature = fetchurl {
+          url = "http://…/features/myplugin1.jar";
+          sha256 = "123…";
+        };
+        srcPlugin = fetchurl {
+          url = "http://…/plugins/myplugin1.jar";
+          sha256 = "123…";
+        };
+      });
+      (plugins.buildEclipseUpdateSite {
+        name = "myplugin2-1.0";
+        src = fetchurl {
+          stripRoot = false;
+          url = "http://…/myplugin2.zip";
+          sha256 = "123…";
+        };
+      });
+    ];
+  };
+}
 ```
