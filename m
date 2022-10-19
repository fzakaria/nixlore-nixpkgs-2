From: "Roman Melnikov" <roman.melnikov@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Add copr-cli and dput to nixpkgs
Date: Wed, 19 Oct 2022 04:32:26 +0000
Message-ID: <196696.patch.90021d50b897@nixpkgs.nixlore.dev>
In-Reply-To: <196696@nixpkgs.nixlore.dev>
References: <196696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196696/commits/90021d50b89727063c51d4c61a86a67c38c542a3
X-GitHub-Login: rvem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tools are needed for publishing Fedora and Ubuntu packages to Copr
and Launchpad.
---
 .../package-management/copr-cli/default.nix   | 27 +++++++++++++++++++
 .../tools/package-management/dput/default.nix | 16 +++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/package-management/copr-cli/default.nix
 create mode 100644 pkgs/tools/package-management/dput/default.nix

diff --git a/pkgs/tools/package-management/copr-cli/default.nix b/pkgs/tools/package-management/copr-cli/default.nix
new file mode 100644
index 000000000000..89a0cbd58ce1
--- /dev/null
+++ b/pkgs/tools/package-management/copr-cli/default.nix
@@ -0,0 +1,27 @@
+{ fetchFromGitHub, python39Packages }:
+
+let
+  inherit (python39Packages) buildPythonApplication;
+  common-src = fetchFromGitHub {
+    owner = "fedora-copr";
+    repo = "copr";
+    rev = "copr-cli-1.95-1";
+    sha256 = "0p6mrir6yhp9mi52dicd4j183bjvxlqdh03w57s7l22fcmrhsz26";
+  };
+  python-copr = buildPythonApplication {
+    propagatedBuildInputs = with python39Packages;
+      [ requests-toolbelt requests marshmallow six munch ];
+    src = common-src;
+    sourceRoot = "./python";
+    name = "copr";
+    version = "1.112";
+  };
+in buildPythonApplication rec {
+  propagatedBuildInputs = with python39Packages;
+    [ requests humanize jinja2 simplejson python-copr ];
+  src = common-src;
+  sourceRoot = "./cli";
+  name = "copr-cli";
+  version = "1.95-1";
+  doCheck = false;
+}
diff --git a/pkgs/tools/package-management/dput/default.nix b/pkgs/tools/package-management/dput/default.nix
new file mode 100644
index 000000000000..3eabc4b555d9
--- /dev/null
+++ b/pkgs/tools/package-management/dput/default.nix
@@ -0,0 +1,16 @@
+{ fetchzip, python39Packages }:
+
+let
+  inherit (python39Packages) buildPythonApplication;
+in
+buildPythonApplication rec {
+  propagatedBuildInputs = with python39Packages;
+    [ debian gpgme pygpgme testscenarios pkgs.gpgme setuptools ];
+  src = fetchzip {
+    url = "https://launchpad.net/ubuntu/+archive/primary/+sourcefiles/dput/1.1.0ubuntu1/dput_1.1.0ubuntu1.tar.xz";
+    sha256 = "1dgmyhmpnw71y1qs9z6npi9m46qh2vjs5g2vvaj1ak57333w2f7d";
+  };
+  name = "dput";
+  version = "1.1.0";
+  doCheck = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e457bc19d40f..2de24208faaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2442,6 +2442,8 @@ with pkgs;
 
   coolreader = libsForQt5.callPackage ../applications/misc/coolreader {};
 
+  copr-cli = callPackage ../tools/package-management/copr-cli {};
+
   corsair = with python3Packages; toPythonApplication corsair-scan;
 
   cosign = callPackage ../tools/security/cosign {
@@ -2516,6 +2518,8 @@ with pkgs;
 
   dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
 
+  dput = callPackage ../tools/package-management/dput {};
+
   dot-http = callPackage ../development/tools/dot-http {
     openssl = openssl_1_1;
     inherit (darwin.apple_sdk.frameworks) Security;
