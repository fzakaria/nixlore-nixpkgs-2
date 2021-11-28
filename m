From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pru: init at 0.2.1
Date: Sun, 28 Nov 2021 04:55:26 +0000
Message-ID: <147653.patch.98fd8b692832@nixpkgs.nixlore.dev>
In-Reply-To: <147653@nixpkgs.nixlore.dev>
References: <147653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147653/commits/98fd8b692832d938fadcd8f50d7ec2e9bcab3d5e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/pru/Gemfile      |  2 ++
 pkgs/tools/text/pru/Gemfile.lock | 13 +++++++++++++
 pkgs/tools/text/pru/default.nix  | 24 ++++++++++++++++++++++++
 pkgs/tools/text/pru/gemset.nix   | 12 ++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 5 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/text/pru/Gemfile
 create mode 100644 pkgs/tools/text/pru/Gemfile.lock
 create mode 100644 pkgs/tools/text/pru/default.nix
 create mode 100644 pkgs/tools/text/pru/gemset.nix

diff --git a/pkgs/tools/text/pru/Gemfile b/pkgs/tools/text/pru/Gemfile
new file mode 100644
index 000000000000..84e6742401e7
--- /dev/null
+++ b/pkgs/tools/text/pru/Gemfile
@@ -0,0 +1,2 @@
+source 'https://rubygems.org'
+gem 'pru'
diff --git a/pkgs/tools/text/pru/Gemfile.lock b/pkgs/tools/text/pru/Gemfile.lock
new file mode 100644
index 000000000000..98a00ad5368b
--- /dev/null
+++ b/pkgs/tools/text/pru/Gemfile.lock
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
diff --git a/pkgs/tools/text/pru/default.nix b/pkgs/tools/text/pru/default.nix
new file mode 100644
index 000000000000..26e743442486
--- /dev/null
+++ b/pkgs/tools/text/pru/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, bundlerApp
+, bundlerUpdateScript
+}:
+
+bundlerApp rec {
+  pname = "pru";
+  gemdir = ./.;
+  exes = [ "pru" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/grosser/pru";
+    description = "Pipeable Ruby";
+    longDescription = ''
+      pru allows to use Ruby scripts as filters, working as a convenient,
+      higher-level replacement of typical text processing tools (like sed, awk,
+      grep etc.).
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ AndersonTorres ];
+  };
+
+  passthru.updateScript = bundlerUpdateScript pname;
+}
diff --git a/pkgs/tools/text/pru/gemset.nix b/pkgs/tools/text/pru/gemset.nix
new file mode 100644
index 000000000000..76d469ef1b72
--- /dev/null
+++ b/pkgs/tools/text/pru/gemset.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 787ea39ae494..744fb87459f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19504,6 +19504,8 @@ with pkgs;
     buildPythonApplication click future six;
   };
 
+  pru = callPackage ../tools/text/pru { };
+
   prospector = callPackage ../development/tools/prospector { };
 
   protobuf = protobuf3_19;
