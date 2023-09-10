From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] pru: migrate to by-name
Date: Sun, 10 Sep 2023 14:21:12 +0000
Message-ID: <254417.patch.e28dbeb0d23e@nixpkgs.nixlore.dev>
In-Reply-To: <254417@nixpkgs.nixlore.dev>
References: <254417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254417/commits/e28dbeb0d23eed1d0e21f140fe2e8b60c9f12eac
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pru/Gemfile      |  2 ++
 pkgs/by-name/pr/pru/Gemfile.lock | 13 +++++++++++++
 pkgs/by-name/pr/pru/gemset.nix   | 12 ++++++++++++
 pkgs/by-name/pr/pru/package.nix  | 24 ++++++++++++++++++++++++
 pkgs/tools/text/pru/Gemfile      |  2 --
 pkgs/tools/text/pru/Gemfile.lock | 13 -------------
 pkgs/tools/text/pru/default.nix  | 24 ------------------------
 pkgs/tools/text/pru/gemset.nix   | 12 ------------
 pkgs/top-level/all-packages.nix  |  2 --
 9 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/pr/pru/Gemfile
 create mode 100644 pkgs/by-name/pr/pru/Gemfile.lock
 create mode 100644 pkgs/by-name/pr/pru/gemset.nix
 create mode 100644 pkgs/by-name/pr/pru/package.nix
 delete mode 100644 pkgs/tools/text/pru/Gemfile
 delete mode 100644 pkgs/tools/text/pru/Gemfile.lock
 delete mode 100644 pkgs/tools/text/pru/default.nix
 delete mode 100644 pkgs/tools/text/pru/gemset.nix

diff --git a/pkgs/by-name/pr/pru/Gemfile b/pkgs/by-name/pr/pru/Gemfile
new file mode 100644
index 000000000000..84e6742401e7
--- /dev/null
+++ b/pkgs/by-name/pr/pru/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'pru'
diff --git a/pkgs/by-name/pr/pru/Gemfile.lock b/pkgs/by-name/pr/pru/Gemfile.lock
new file mode 100644
index 000000000000..98a00ad5368b
--- /dev/null
+++ b/pkgs/by-name/pr/pru/Gemfile.lock
@@ -0,0 +1,13 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    pru (0.2.1)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  pru
+
+BUNDLED WITH
+   2.1.4
diff --git a/pkgs/by-name/pr/pru/gemset.nix b/pkgs/by-name/pr/pru/gemset.nix
new file mode 100644
index 000000000000..76d469ef1b72
--- /dev/null
+++ b/pkgs/by-name/pr/pru/gemset.nix
@@ -0,0 +1,12 @@
+{
+  pru = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1imavf7wlbdfxvkrf838pp3cyfib0r7nzv0chnhyxagy1kk969r2";
+      type = "gem";
+    };
+    version = "0.2.1";
+  };
+}
diff --git a/pkgs/by-name/pr/pru/package.nix b/pkgs/by-name/pr/pru/package.nix
new file mode 100644
index 000000000000..5126c6dc0e27
--- /dev/null
+++ b/pkgs/by-name/pr/pru/package.nix
@@ -0,0 +1,24 @@
+{ lib
+, bundlerApp
+, bundlerUpdateScript
+}:
+
+bundlerApp {
+  pname = "pru";
+  gemdir = ./.;
+  exes = [ "pru" ];
+
+  meta = {
+    homepage = "https://github.com/grosser/pru";
+    description = "Pipeable Ruby";
+    longDescription = ''
+      pru allows to use Ruby scripts as filters, working as a convenient,
+      higher-level replacement of typical text processing tools (like sed, awk,
+      grep etc.).
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+
+  passthru.updateScript = bundlerUpdateScript "pru";
+}
diff --git a/pkgs/tools/text/pru/Gemfile b/pkgs/tools/text/pru/Gemfile
deleted file mode 100644
index 84e6742401e7..000000000000
--- a/pkgs/tools/text/pru/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'pru'
diff --git a/pkgs/tools/text/pru/Gemfile.lock b/pkgs/tools/text/pru/Gemfile.lock
deleted file mode 100644
index 98a00ad5368b..000000000000
--- a/pkgs/tools/text/pru/Gemfile.lock
+++ /dev/null
@@ -1,13 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    pru (0.2.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  pru
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/text/pru/default.nix b/pkgs/tools/text/pru/default.nix
deleted file mode 100644
index 5126c6dc0e27..000000000000
--- a/pkgs/tools/text/pru/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, bundlerApp
-, bundlerUpdateScript
-}:
-
-bundlerApp {
-  pname = "pru";
-  gemdir = ./.;
-  exes = [ "pru" ];
-
-  meta = {
-    homepage = "https://github.com/grosser/pru";
-    description = "Pipeable Ruby";
-    longDescription = ''
-      pru allows to use Ruby scripts as filters, working as a convenient,
-      higher-level replacement of typical text processing tools (like sed, awk,
-      grep etc.).
-    '';
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-
-  passthru.updateScript = bundlerUpdateScript "pru";
-}
diff --git a/pkgs/tools/text/pru/gemset.nix b/pkgs/tools/text/pru/gemset.nix
deleted file mode 100644
index 76d469ef1b72..000000000000
--- a/pkgs/tools/text/pru/gemset.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  pru = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1imavf7wlbdfxvkrf838pp3cyfib0r7nzv0chnhyxagy1kk969r2";
-      type = "gem";
-    };
-    version = "0.2.1";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02e7015e2cf3..d424ea1a3e4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24552,8 +24552,6 @@ with pkgs;
 
   pyp = callPackage ../tools/text/pyp { };
 
-  pru = callPackage ../tools/text/pru { };
-
   prospector = callPackage ../development/tools/prospector { };
 
   protobuf = protobuf3_24;
