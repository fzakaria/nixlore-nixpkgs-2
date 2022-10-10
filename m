From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] python3Packages.pymagnitude-lite: init at 0.1.143
Date: Mon, 10 Oct 2022 19:43:42 +0000
Message-ID: <195402.patch.6c49556c3675@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/6c49556c36752301b5d672c18414f7a38ff9c4fd
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymagnitude-lite/default.nix              | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymagnitude-lite/default.nix

diff --git a/pkgs/development/python-modules/pymagnitude-lite/default.nix b/pkgs/development/python-modules/pymagnitude-lite/default.nix
new file mode 100644
index 000000000000..956cea2bf339
--- /dev/null
+++ b/pkgs/development/python-modules/pymagnitude-lite/default.nix
@@ -0,0 +1,32 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, unittestCheckHook
+, pybind11
+, lib
+, numpy
+, lz4
+, fasteners
+, xxhash
+}: buildPythonPackage rec {
+  pname = "pymagnitude-lite";
+  version = "0.1.143";
+  src = fetchFromGitHub {
+    owner = "neumi";
+    repo = "magnitude";
+    rev = "${version}";
+    hash = "";
+  };
+
+  propagatedBuildInputs = [ numpy lz4 xxhash fasteners ];
+
+  checkInputs = [ unittestCheckHook ];
+
+  unittestFlags = [ "-v" "-s" "tests" ];
+
+  meta = with lib; {
+    description = "Magnitude fork that only supports Word2Vec, GloVe and fastText embeddings";
+    homepage = "https://github.com/neuml/magnitude";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ehllie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9dc15c7b886e..107b260e9cc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8137,6 +8137,8 @@ in {
 
   pymaging_png = callPackage ../development/python-modules/pymaging_png { };
 
+  pymagnitude-lite = callPackage ../development/python-modules/pymagnitude-lite { };
+
   pymailgunner = callPackage ../development/python-modules/pymailgunner { };
 
   pymanopt = callPackage ../development/python-modules/pymanopt { };
