From: "Rehno Lindeque" <rehno.lindeque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.segments-ai: init at 1.0.5
Date: Thu, 15 Sep 2022 18:45:33 +0000
Message-ID: <191371.patch.742c782d2bc5@nixpkgs.nixlore.dev>
In-Reply-To: <191371@nixpkgs.nixlore.dev>
References: <191371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191371/commits/742c782d2bc535bad8e2bb11aea93cf8bf92cb37
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/segments-ai/default.nix    | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/segments-ai/default.nix

diff --git a/pkgs/development/python-modules/segments-ai/default.nix b/pkgs/development/python-modules/segments-ai/default.nix
new file mode 100644
index 000000000000..38f0e5ff41e4
--- /dev/null
+++ b/pkgs/development/python-modules/segments-ai/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+# from requirements.txt
+, numpy
+, pillow
+, requests
+, tqdm
+, pydantic
+, typing-extensions
+, types-pillow
+, types-requests
+}:
+
+buildPythonPackage rec {
+  pname = "segments-ai";
+  version = "1.0.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Bd9oKWs+iT4otezQ+VSh3rfv+pDrRME2QIyehPaLWgM=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pillow
+    requests
+    tqdm
+    pydantic
+    typing-extensions
+    types-pillow
+    types-requests
+  ];
+
+  # tests are not published to pypi
+  doCheck = false;
+
+  pythonImportsCheck = [ "segments" ];
+
+  meta = with lib; {
+    description = "A training data platform for computer vision engineers and labeling teams";
+    homepage = "https://github.com/segments-ai/segments-ai";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rehno-lindeque ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2405078c9f13..7da1747dd151 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9927,6 +9927,8 @@ in {
 
   segments = callPackage ../development/python-modules/segments { };
 
+  segments-ai = callPackage ../development/python-modules/segments-ai { };
+
   segno = callPackage ../development/python-modules/segno { };
 
   segyio = toPythonModule (callPackage ../development/python-modules/segyio {
