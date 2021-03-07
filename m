From: =?utf-8?q?Jakub_K=C4=85dzio=C5=82ka?= <kuba@kadziolka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] naproche: init at 0.1.0.0
Date: Sun, 07 Mar 2021 15:48:36 +0000
Message-ID: <115339.patch.c30bf7628a46@nixpkgs.nixlore.dev>
In-Reply-To: <115339@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339/commits/c30bf7628a466aa8ff39873e4b24d46eb9bca6a7
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/naproche/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/science/logic/naproche/default.nix

diff --git a/pkgs/applications/science/logic/naproche/default.nix b/pkgs/applications/science/logic/naproche/default.nix
new file mode 100644
index 000000000000..dfea046a4624
--- /dev/null
+++ b/pkgs/applications/science/logic/naproche/default.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, haskellPackages }:
+
+with haskellPackages; mkDerivation {
+  pname = "Naproche-SAD";
+  version = "0.1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "naproche-community";
+    repo = "naproche";
+    # This revision is used by Isabelle
+    rev = "755224402e36bf8276c9e3d5a8eeb024bb911b85";
+    sha256 = "0zlxj10iksnn3j295b91n23y9cxwxa8d95c326karsv59bpzvaz3";
+  };
+
+  isExecutable = true;
+  # test suite requires 'stack exec'
+  doCheck = false;
+  libraryToolDepends = [ hpack ];
+
+  executableHaskellDepends = [
+    base bytestring containers ghc-prim mtl network process split text
+    threads time transformers utf8-string uuid yaml
+  ];
+
+  prePatch = "hpack";
+
+  homepage = "https://github.com/naproche-community/naproche#readme";
+  description = "Write formal proofs in natural language and LaTeX";
+  maintainers = with lib.maintainers; [ NieDzejkob ];
+  license = lib.licenses.gpl3Only;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34540ed59b1e..ea3fd91427e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29653,6 +29653,8 @@ in
 
   monosat = callPackage ../applications/science/logic/monosat {};
 
+  naproche = callPackage ../applications/science/logic/naproche { };
+
   opensmt = callPackage ../applications/science/logic/opensmt { };
 
   ott = callPackage ../applications/science/logic/ott { };
