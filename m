From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fusumaPlugins.keypress: init at 0.5.0
Date: Sun, 11 Sep 2022 14:28:59 +0000
Message-ID: <190783.patch.a094eba9af42@nixpkgs.nixlore.dev>
In-Reply-To: <190783@nixpkgs.nixlore.dev>
References: <190783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190783/commits/a094eba9af42a95f74e8943e7b6b1e27d3ecf92e
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fusuma/fusuma-plugin-keypress/Gemfile     |  2 ++
 .../fusuma-plugin-keypress/Gemfile.lock       | 15 ++++++++++++
 .../fusuma/fusuma-plugin-keypress/gemset.nix  | 23 +++++++++++++++++++
 pkgs/tools/inputmethods/fusuma/plugins.nix    | 16 +++++++++++++
 4 files changed, 56 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/Gemfile
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/Gemfile.lock
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/gemset.nix

diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/Gemfile b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/Gemfile
new file mode 100644
index 000000000000..e7f73d2c40ac
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'fusuma-plugin-appmatcher'
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/Gemfile.lock b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/Gemfile.lock
new file mode 100644
index 000000000000..8370b5eb7032
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    fusuma (2.4.1)
+    fusuma-plugin-keypress (0.5.0)
+      fusuma (~> 2.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  fusuma-plugin-keypress
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/gemset.nix b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/gemset.nix
new file mode 100644
index 000000000000..34ad36492920
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-keypress/gemset.nix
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
+  fusuma-plugin-keypress = {
+    dependencies = ["fusuma"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "150b9pjwyws8fscgpsrqvljs1q5hs7g0yxvj0z185f27m6vfc0vr";
+      type = "gem";
+    };
+    version = "0.5.0";
+  };
+}
diff --git a/pkgs/tools/inputmethods/fusuma/plugins.nix b/pkgs/tools/inputmethods/fusuma/plugins.nix
index 57b73f28a4bc..2a4b9cfbd47e 100644
--- a/pkgs/tools/inputmethods/fusuma/plugins.nix
+++ b/pkgs/tools/inputmethods/fusuma/plugins.nix
@@ -22,4 +22,20 @@
       platforms = platforms.linux;
     };
   };
+
+  keypress = bundlerApp {
+    pname = "fusuma-plugin-keypress";
+    gemdir = ./fusuma-plugin-keypress;
+    exes = [ "fusuma-keypress" ];
+                            
+    passthru.updateScript = bundlerUpdateScript "fusuma-plugin-keypress";
+    
+    meta = with lib; {
+      description = "Keypress combination plugin for Fusuma";
+      homepage = "https://github.com/iberianpig/fusuma-plugin-keypress";
+      license = licenses.mit;
+      maintainers = with maintainers; [ lazygeniusman ];
+      platforms = platforms.linux;
+    };
+  };
 }
