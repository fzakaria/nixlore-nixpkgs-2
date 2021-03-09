From: "Niklaus Giger" <niklaus.giger@member.fsf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] watir: init at 6.18.0 (#21073)
Date: Tue, 09 Mar 2021 09:47:48 +0000
Message-ID: <115501.patch.5ad508c2048c@nixpkgs.nixlore.dev>
In-Reply-To: <115501@nixpkgs.nixlore.dev>
References: <115501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115501/commits/5ad508c2048c652e5abec3384bcebcefff48c213
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/watir/Gemfile      |  2 +
 pkgs/applications/misc/watir/Gemfile.lock | 22 +++++++++
 pkgs/applications/misc/watir/default.nix  | 14 ++++++
 pkgs/applications/misc/watir/gemset.nix   | 55 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  1 +
 5 files changed, 94 insertions(+)
 create mode 100644 pkgs/applications/misc/watir/Gemfile
 create mode 100644 pkgs/applications/misc/watir/Gemfile.lock
 create mode 100644 pkgs/applications/misc/watir/default.nix
 create mode 100644 pkgs/applications/misc/watir/gemset.nix

diff --git a/pkgs/applications/misc/watir/Gemfile b/pkgs/applications/misc/watir/Gemfile
new file mode 100644
index 000000000000..61480547787f
--- /dev/null
+++ b/pkgs/applications/misc/watir/Gemfile
@@ -0,0 +1,2 @@
+source "https://rubygems.org"
+gem "watir"
diff --git a/pkgs/applications/misc/watir/Gemfile.lock b/pkgs/applications/misc/watir/Gemfile.lock
new file mode 100644
index 000000000000..c8425c28193a
--- /dev/null
+++ b/pkgs/applications/misc/watir/Gemfile.lock
@@ -0,0 +1,22 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    childprocess (3.0.0)
+    regexp_parser (2.1.1)
+    rubyzip (2.3.0)
+    selenium-webdriver (3.142.7)
+      childprocess (>= 0.5, < 4.0)
+      rubyzip (>= 1.2.2)
+    watir (6.18.0)
+      regexp_parser (>= 1.2, < 3)
+      selenium-webdriver (>= 3.8)
+
+PLATFORMS
+  ruby
+  x86_64-linux
+
+DEPENDENCIES
+  watir
+
+BUNDLED WITH
+   2.2.9
diff --git a/pkgs/applications/misc/watir/default.nix b/pkgs/applications/misc/watir/default.nix
new file mode 100644
index 000000000000..837d3d51a120
--- /dev/null
+++ b/pkgs/applications/misc/watir/default.nix
@@ -0,0 +1,14 @@
+{ lib, bundlerEnv, bundlerUpdateScript }:
+
+bundlerEnv {
+  pname = "watir";
+  gemdir = ./.;
+
+  meta = with lib; {
+    description = "Watir is an open source Ruby library for automating tests.";
+    homepage    = "http://watir.github.io/";
+    license     = licenses.mit;
+    maintainers = with maintainers; [ ngiger ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/misc/watir/gemset.nix b/pkgs/applications/misc/watir/gemset.nix
new file mode 100644
index 000000000000..b3857880b429
--- /dev/null
+++ b/pkgs/applications/misc/watir/gemset.nix
@@ -0,0 +1,55 @@
+{
+  childprocess = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ic028k8xgm2dds9mqnvwwx3ibaz32j8455zxr9f4bcnviyahya5";
+      type = "gem";
+    };
+    version = "3.0.0";
+  };
+  regexp_parser = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0vg7imjnfcqjx7kw94ccj5r78j4g190cqzi1i59sh4a0l940b9cr";
+      type = "gem";
+    };
+    version = "2.1.1";
+  };
+  rubyzip = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0590m2pr9i209pp5z4mx0nb1961ishdiqb28995hw1nln1d1b5ji";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+  selenium-webdriver = {
+    dependencies = ["childprocess" "rubyzip"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0adcvp86dinaqq3nhf8p3m0rl2g6q0a4h52k0i7kdnsg1qz9k86y";
+      type = "gem";
+    };
+    version = "3.142.7";
+  };
+  watir = {
+    dependencies = ["regexp_parser" "selenium-webdriver"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1kqr2a5ka9zkvngza5lwlhw9wkig0pf4c2frqhy06xxh00zrh39x";
+      type = "gem";
+    };
+    version = "6.18.0";
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54fd6a9e4ae2..7d3408492eae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25135,6 +25135,7 @@ in
   viber = callPackage ../applications/networking/instant-messengers/viber { };
 
   wavebox = callPackage ../applications/networking/instant-messengers/wavebox { };
+  watir = callPackage ../applications/misc/watir { };
 
   sonic-pi = libsForQt5.callPackage ../applications/audio/sonic-pi { };
 
