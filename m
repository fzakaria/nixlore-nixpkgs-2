From: "Zachary Newman" <z@znewman.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kenlm: init at unstable-2020-11-14
Date: Sun, 15 Nov 2020 02:34:03 +0000
Message-ID: <103858.patch.9e5bf5765ed7@nixpkgs.nixlore.dev>
In-Reply-To: <103858@nixpkgs.nixlore.dev>
References: <103858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103858/commits/9e5bf5765ed7ac1a796376e3a6459e60fc318b46
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/kenlm/default.nix | 37 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/text/kenlm/default.nix

diff --git a/pkgs/tools/text/kenlm/default.nix b/pkgs/tools/text/kenlm/default.nix
new file mode 100644
index 000000000000..c03d5a6edfac
--- /dev/null
+++ b/pkgs/tools/text/kenlm/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, cmake, boost, eigen, xz, zlib, bzip2 }:
+
+stdenv.mkDerivation rec {
+  pname = "kenlm-unstable";
+  version = "2020-11-03";
+
+  src = fetchFromGitHub {
+    owner = "kpu";
+    repo = "kenlm";
+    rev = "d70e28403f07e88b276c6bd9f162d2a428530f2e";
+    sha256 = "1ia9mj1cqd4bg6311fpay05awnx8kmmqb53jwq9yhv7kcvsa6yay";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ boost eigen xz zlib bzip2 ];
+
+  meta = with stdenv.lib; {
+    description = "Faster and Smaller Language Model Queries";
+    longDescription = ''
+      KenLM estimates, filters, and queries language models.
+
+      Estimation is fast and scalable due to streaming algorithms explained in the paper:
+
+      Scalable Modified Kneser-Ney Language Model Estimation
+      Kenneth Heafield, Ivan Pouzyrevsky, Jonathan H. Clark, and Philipp Koehn. ACL, Sofia, Bulgaria, 4—9 August, 2013.
+
+      Querying is fast and low-memory, as shown in the paper:
+
+      KenLM: Faster and Smaller Language Model Queries
+      Kenneth Heafield. WMT at EMNLP, Edinburgh, Scotland, United Kingdom, 30—31 July, 2011.
+    '';
+    homepage = "https://kheafield.com/code/kenlm/";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ znewman01 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2efe9633b92..b7769d876983 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2294,6 +2294,8 @@ in
 
   kapacitor = callPackage ../servers/monitoring/kapacitor { };
 
+  kenlm = callPackage ../tools/text/kenlm { };
+
   kisslicer = callPackage ../tools/misc/kisslicer { };
 
   klaus = with python3Packages; toPythonApplication klaus;
