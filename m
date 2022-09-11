From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fusumaPlugins.tap: init at 0.4.2
Date: Sun, 11 Sep 2022 14:29:01 +0000
Message-ID: <190783.patch.c35c536a99a2@nixpkgs.nixlore.dev>
In-Reply-To: <190783@nixpkgs.nixlore.dev>
References: <190783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190783/commits/c35c536a99a2b4e24ef66b224f33512e7c66df57
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fusuma/fusuma-plugin-tap/Gemfile          |  2 ++
 .../fusuma/fusuma-plugin-tap/Gemfile.lock     | 15 ++++++++++++
 .../fusuma/fusuma-plugin-tap/gemset.nix       | 23 +++++++++++++++++++
 pkgs/tools/inputmethods/fusuma/plugins.nix    | 16 +++++++++++++
 4 files changed, 56 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/Gemfile
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/Gemfile.lock
 create mode 100644 pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/gemset.nix

diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/Gemfile b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/Gemfile
new file mode 100644
index 000000000000..a3ae87c786fb
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'fusuma-plugin-tap'
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/Gemfile.lock b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/Gemfile.lock
new file mode 100644
index 000000000000..bff2f702cfbf
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/Gemfile.lock
@@ -0,0 +1,15 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    fusuma (2.4.1)
+    fusuma-plugin-tap (0.4.2)
+      fusuma (~> 2.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  fusuma-plugin-tap
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/gemset.nix b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/gemset.nix
new file mode 100644
index 000000000000..5a08802558f8
--- /dev/null
+++ b/pkgs/tools/inputmethods/fusuma/fusuma-plugin-tap/gemset.nix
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
+  fusuma-plugin-tap = {
+    dependencies = ["fusuma"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0jlw08iw20fpykjglzj4c2fy3z13zsnmi63zbfpn0gmvs05869ys";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+}
diff --git a/pkgs/tools/inputmethods/fusuma/plugins.nix b/pkgs/tools/inputmethods/fusuma/plugins.nix
index bd73de549924..54c95919a7ff 100644
--- a/pkgs/tools/inputmethods/fusuma/plugins.nix
+++ b/pkgs/tools/inputmethods/fusuma/plugins.nix
@@ -61,4 +61,20 @@
       platforms = platforms.linux;
     };
   };
+
+  tap = bundlerApp {
+    pname = "fusuma-plugin-tap";
+    gemdir = ./fusuma-plugin-tap;
+    exes = [ "fusuma-tap" ];
+                                       
+    passthru.updateScript = bundlerUpdateScript "fusuma-plugin-tap";
+    
+    meta = with lib; {
+      description = "Recognize multitouch tap plugin for Fusuma";
+      homepage = "https://github.com/iberianpig/fusuma-plugin-tap";
+      license = licenses.mit;
+      maintainers = with maintainers; [ lazygeniusman ];
+      platforms = platforms.linux;
+    };
+  };
 }
