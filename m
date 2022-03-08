From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treepl: init at 1.0
Date: Tue, 08 Mar 2022 14:35:58 +0000
Message-ID: <163336.patch.eb44c1b42070@nixpkgs.nixlore.dev>
In-Reply-To: <163336@nixpkgs.nixlore.dev>
References: <163336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163336/commits/eb44c1b42070f6492b5441f67995f8bb4f9a162f
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/treepl/default.nix        | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/science/biology/treepl/default.nix

diff --git a/pkgs/applications/science/biology/treepl/default.nix b/pkgs/applications/science/biology/treepl/default.nix
new file mode 100644
index 000000000000..eb6ab8d1cf72
--- /dev/null
+++ b/pkgs/applications/science/biology/treepl/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, nlopt, adolc }:
+
+stdenv.mkDerivation rec {
+  pname = "treepl";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "blackrim";
+    repo = "treePL";
+    sha256 = "0pcqg6y2dqrkflmpsrggaaf6xf0x6qa5d4rrzjkk1vp42d7k2s4y";
+    rev = "${version}";
+  };
+
+  buildInputs = [ nlopt adolc ];
+
+  makeFlags = [ "prefix=$(out)/bin/" ];
+
+  sourceRoot = "source/src";
+
+  preInstall = "mkdir -p $out/bin";
+
+  meta = with lib; {
+    description = "Phylogenetic penalized likelihood program";
+    homepage = "https://github.com/blackrim/treePL/wiki";
+    maintainers = [ maintainers.bzizou ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57793651b10d..d3bedda4b960 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32136,6 +32136,8 @@ with pkgs;
 
   tebreak = callPackage ../applications/science/biology/tebreak { };
 
+  treepl = callPackage ../applications/science/biology/treepl { };
+
   trimal = callPackage ../applications/science/biology/trimal { };
 
   truvari = callPackage ../applications/science/biology/truvari { };
