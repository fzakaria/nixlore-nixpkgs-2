From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] fusuma: 1.3.0 -> 2.4.1
Date: Sun, 11 Sep 2022 14:28:57 +0000
Message-ID: <190783.patch.90f10bdacd85@nixpkgs.nixlore.dev>
In-Reply-To: <190783@nixpkgs.nixlore.dev>
References: <190783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190783/commits/90f10bdacd85ec6ce5f151de16653faedd0b56c2
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fusuma/Gemfile             |  2 --
 pkgs/tools/inputmethods/fusuma/Gemfile.lock        | 13 -------------
 pkgs/tools/inputmethods/fusuma/default.nix         |  4 ++--
 pkgs/tools/inputmethods/fusuma/fusuma/Gemfile      |  2 ++
 pkgs/tools/inputmethods/fusuma/fusuma/Gemfile.lock | 13 +++++++++++++
 pkgs/tools/inputmethods/fusuma/fusuma/gemset.nix   | 12 ++++++++++++
 pkgs/tools/inputmethods/fusuma/gemset.nix          | 12 ------------
 7 files changed, 29 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/tools/inputmethods/fusuma/Gemfile
 delete mode 100644 pkgs/tools/inputmethods/fusuma/Gemfile.lock
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma/Gemfile
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma/Gemfile.lock
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma/gemset.nix
 delete mode 100644 pkgs/tools/inputmethods/fusuma/gemset.nix

diff --git a/pkgs/tools/inputmethods/fusuma/Gemfile b/pkgs/tools/inputmethods/fusuma/Gemfile
deleted file mode 100644
index 9aa2c3ac71a8..000000000000
--- a/pkgs/tools/inputmethods/fusuma/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem "fusuma"
diff --git a/pkgs/tools/inputmethods/fusuma/Gemfile.lock b/pkgs/tools/inputmethods/fusuma/Gemfile.lock
deleted file mode 100644
index 1ca313c6cd54..000000000000
--- a/pkgs/tools/inputmethods/fusuma/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    fusuma (1.3.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  fusuma
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/inputmethods/fusuma/default.nix b/pkgs/tools/inputmethods/fusuma/default.nix
index 7ed5bc99f46b..3fa1b0d70aa5 100644
--- a/pkgs/tools/inputmethods/fusuma/default.nix
+++ b/pkgs/tools/inputmethods/fusuma/default.nix
@@ -2,7 +2,7 @@
 
 bundlerApp {
   pname = "fusuma";
-  gemdir = ./.;
+  gemdir = ./fusuma;
   exes = [ "fusuma" ];
 
   nativeBuildInputs = [ makeWrapper ];
@@ -18,7 +18,7 @@ bundlerApp {
     description = "Multitouch gestures with libinput driver on X11, Linux";
     homepage = "https://github.com/iberianpig/fusuma";
     license = licenses.mit;
-    maintainers = with maintainers; [ jfrankenau nicknovitski Br1ght0ne ];
+    maintainers = with maintainers; [ jfrankenau nicknovitski Br1ght0ne lazygeniusman ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma/Gemfile b/pkgs/tools/inputmethods/fusuma/fusuma/Gemfile
new file mode 100644
index 000000000000..d748dc05815c
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'fusuma'
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma/Gemfile.lock b/pkgs/tools/inputmethods/fusuma/fusuma/Gemfile.lock
new file mode 100644
index 000000000000..fca7f77f9071
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    fusuma (2.4.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  fusuma
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma/gemset.nix b/pkgs/tools/inputmethods/fusuma/fusuma/gemset.nix
new file mode 100644
index 000000000000..042ba614c76d
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma/gemset.nix
@@ -0,0 +1,12 @@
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
+}
diff --git a/pkgs/tools/inputmethods/fusuma/gemset.nix b/pkgs/tools/inputmethods/fusuma/gemset.nix
deleted file mode 100644
index 87e0ae14da8c..000000000000
--- a/pkgs/tools/inputmethods/fusuma/gemset.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  fusuma = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "150jc8jyqj3w4k13lf1ihqmm2sld1yawp4jwnf43jixnc9rmzx6f";
-      type = "gem";
-    };
-    version = "1.3.0";
-  };
-}
