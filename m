From: "Conrad Mearns" <conradmearns@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neuralcoref: init at 4.0
Date: Sat, 13 Jun 2020 19:43:25 +0000
Message-ID: <90252.patch.7775cfbf0f48@nixpkgs.nixlore.dev>
In-Reply-To: <90252@nixpkgs.nixlore.dev>
References: <90252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90252/commits/7775cfbf0f48a813174845091131ee255ed5dc50
X-GitHub-Login: ConradMearns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neuralcoref/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/neuralcoref/default.nix

diff --git a/pkgs/development/python-modules/neuralcoref/default.nix b/pkgs/development/python-modules/neuralcoref/default.nix
new file mode 100644
index 000000000000..cd9b1ccf28e1
--- /dev/null
+++ b/pkgs/development/python-modules/neuralcoref/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, spacy
+, cython
+, pytest
+, boto3
+}:
+
+buildPythonPackage rec {
+  pname = "neuralcoref";
+  version = "4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "23aee7418edf5c2e90b3f9f15931563b07ded8c59de386ae654b403322430ad9";
+  };
+
+  propagatedBuildInputs = [
+    spacy
+    cython
+    pytest
+    boto3
+  ];
+
+  checkInputs = [
+    pytest
+  ];
+
+  doCheck = false;
+  # checkPhase = ''
+  #   ${python.interpreter} -m pytest spacy/tests --vectors --models --slow
+  # '';
+
+  meta = with lib; {
+    description = "Neuralcoref: Coreference Resolution in spaCy with Neural Networks";
+    homepage = "https://github.com/huggingface/neuralcoref";
+    license = licenses.mit;
+    maintainers = with maintainers; [ conradmearns ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 762dc1cd4693..8a287cb1ac98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7369,6 +7369,8 @@ in {
 
   rxv     = callPackage ../development/python-modules/rxv     { };
 
+  neuralcoref = callPackage ../development/python-modules/neuralcoref {};
+
 });
 
 in fix' (extends overrides packages)
