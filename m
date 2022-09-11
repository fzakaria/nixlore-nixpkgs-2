From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fusumaPlugins.wmctrl: init at 1.1.0
Date: Sun, 11 Sep 2022 14:29:02 +0000
Message-ID: <190783.patch.758f1ec30dee@nixpkgs.nixlore.dev>
In-Reply-To: <190783@nixpkgs.nixlore.dev>
References: <190783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190783/commits/758f1ec30dee173162d56c3c09f15457cfd26785
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fusuma/fusuma-plugin-wmctrl/Gemfile       |  2 +
 .../fusuma/fusuma-plugin-wmctrl/Gemfile.lock  | 15 +++++
 .../fusuma/fusuma-plugin-wmctrl/gemset.nix    | 23 ++++++++
 pkgs/tools/inputmethods/fusuma/plugins.nix    | 57 +++++++++++++------
 4 files changed, 80 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/Gemfile
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/Gemfile.lock
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/gemset.nix

diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/Gemfile b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/Gemfile
new file mode 100644
index 000000000000..4e6826585458
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'fusuma-plugin-wmctrl'
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/Gemfile.lock b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/Gemfile.lock
new file mode 100644
index 000000000000..68ede2aaba4d
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    fusuma (2.4.1)
+    fusuma-plugin-wmctrl (1.1.0)
+      fusuma (~> 2.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  fusuma-plugin-wmctrl
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/gemset.nix b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/gemset.nix
new file mode 100644
index 000000000000..7b3a0cf88a08
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-wmctrl/gemset.nix
@@ -0,0 +1,23 @@
+{
+  fusuma = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0rq64grp98w7msjmj24hlxy1jqzqn96r81x4z09aq2v532cgqy4f";
+      type = "gem";
+    };
+    version = "2.4.1";
+  };
+  fusuma-plugin-wmctrl = {
+    dependencies = ["fusuma"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ji1cp9lvxmcp29rcnplq986wfdqvbxk55xmdkyy6rcxg8x5kmv7";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+}
diff --git a/pkgs/tools/inputmethods/fusuma/plugins.nix b/pkgs/tools/inputmethods/fusuma/plugins.nix
index 54c95919a7ff..c8fbdd546214 100644
--- a/pkgs/tools/inputmethods/fusuma/plugins.nix
+++ b/pkgs/tools/inputmethods/fusuma/plugins.nix
@@ -4,16 +4,16 @@
     pname = "fusuma-plugin-appmatcher";
     gemdir = ./fusuma-plugin-appmatcher;
     exes = [ "fusuma-appmatcher" ];
-    
+
     nativeBuildInputs = [ makeWrapper ];
-    
+
     postBuild = ''
-    wrapProgram "$out/bin/fusuma-appmatcher" \
-      --prefix PATH : ${lib.makeBinPath [ libinput fusuma ]}
-      '';
-      
+      wrapProgram "$out/bin/fusuma-appmatcher" \
+        --prefix PATH : ${lib.makeBinPath [ libinput fusuma ]}
+    '';
+
     passthru.updateScript = bundlerUpdateScript "fusuma-plugin-appmatcher";
-    
+
     meta = with lib; {
       description = "Configure app-specific gestures plugin for Fusuma";
       homepage = "https://github.com/iberianpig/fusuma-plugin-appmatcher";
@@ -27,9 +27,9 @@
     pname = "fusuma-plugin-keypress";
     gemdir = ./fusuma-plugin-keypress;
     exes = [ "fusuma-keypress" ];
-                            
+
     passthru.updateScript = bundlerUpdateScript "fusuma-plugin-keypress";
-    
+
     meta = with lib; {
       description = "Keypress combination plugin for Fusuma";
       homepage = "https://github.com/iberianpig/fusuma-plugin-keypress";
@@ -43,16 +43,16 @@
     pname = "fusuma-plugin-sendkey";
     gemdir = ./fusuma-plugin-sendkey;
     exes = [ "fusuma-sendkey" ];
-    
+
     nativeBuildInputs = [ makeWrapper ];
-    
+
     postBuild = ''
-    wrapProgram "$out/bin/fusuma-sendkey" \
-      --prefix PATH : ${lib.makeBinPath [ libinput fusuma ]}
+      wrapProgram "$out/bin/fusuma-sendkey" \
+        --prefix PATH : ${lib.makeBinPath [ libinput fusuma ]}
     '';
-    
+
     passthru.updateScript = bundlerUpdateScript "fusuma-plugin-sendkey";
-    
+
     meta = with lib; {
       description = "Send virtual keyboard events plugin for Fusuma";
       homepage = "https://github.com/iberianpig/fusuma-plugin-sendkey";
@@ -66,9 +66,9 @@
     pname = "fusuma-plugin-tap";
     gemdir = ./fusuma-plugin-tap;
     exes = [ "fusuma-tap" ];
-                                       
+
     passthru.updateScript = bundlerUpdateScript "fusuma-plugin-tap";
-    
+
     meta = with lib; {
       description = "Recognize multitouch tap plugin for Fusuma";
       homepage = "https://github.com/iberianpig/fusuma-plugin-tap";
@@ -77,4 +77,27 @@
       platforms = platforms.linux;
     };
   };
+
+  wmctrl = bundlerApp {
+    pname = "fusuma-plugin-wmctrl";
+    gemdir = ./fusuma-plugin-wmctrl;
+    exes = [ "fusuma-wmctrl" ];
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    postBuild = ''
+      wrapProgram "$out/bin/fusuma-wmctrl" \
+        --prefix PATH : ${lib.makeBinPath [ libinput fusuma ]}
+    '';
+
+    passthru.updateScript = bundlerUpdateScript "fusuma-plugin-wmctrl";
+
+    meta = with lib; {
+      description = "Window Manager plugin for Fusuma";
+      homepage = "https://github.com/iberianpig/fusuma-plugin-wmctrl";
+      license = licenses.mit;
+      maintainers = with maintainers; [ lazygeniusman ];
+      platforms = platforms.linux;
+    };
+  };
 }
