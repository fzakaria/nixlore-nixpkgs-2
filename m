From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] streamlit: add patch for CVE-2022-35918
Date: Wed, 31 Aug 2022 08:36:49 +0000
Message-ID: <189089.patch.8b839e576096@nixpkgs.nixlore.dev>
In-Reply-To: <189089@nixpkgs.nixlore.dev>
References: <189089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189089/commits/8b839e5760968a40945a90697e8b0480301c4aef
X-GitHub-Login: atanhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../machine-learning/streamlit/default.nix    | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/applications/science/machine-learning/streamlit/default.nix b/pkgs/applications/science/machine-learning/streamlit/default.nix
index f439b113d1ab..b2fedfac17a8 100755
--- a/pkgs/applications/science/machine-learning/streamlit/default.nix
+++ b/pkgs/applications/science/machine-learning/streamlit/default.nix
@@ -3,6 +3,10 @@
   lib,
   buildPythonApplication,
   fetchPypi,
+  fetchpatch,
+
+  unzip,
+  zip,
 
   # Build inputs
   altair,
@@ -49,6 +53,37 @@ in buildPythonApplication rec {
     sha256 = "1dzb68a8n8wvjppcmqdaqnh925b2dg6rywv51ac9q09zjxb6z11n";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-35918.patch";
+      url = "https://github.com/streamlit/streamlit/commit/80d9979d5f4a00217743d607078a1d867fad8acf.patch";
+      sha256 = "sha256-AyVF/VUKUEKz0RF9CzW2eco0lY0xVd3hPc88D7VZ5Xw=";
+      stripLen = 1;
+      # tests not included in wheel
+      excludes = [ "tests/streamlit/components_test.py" ];
+    })
+  ];
+  # extract wheel, run normal patch phase, repack wheel.
+  # effectively a "wheelPatchPhase". not a normal thing
+  # to do but needs must.
+  patchPhase = ''
+    wheelFile="$(realpath -s dist/*.whl)"
+    pushd "$(mktemp -d)"
+
+    unzip -q "$wheelFile"
+
+    patchPhase
+
+    newZip="$(mktemp -d)"/new.zip
+    zip -rq "$newZip" *
+    rm -rf "$wheelFile"
+    cp "$newZip" "$wheelFile"
+
+    popd
+  '';
+
+  nativeBuildInputs = [ unzip zip ];
+
   propagatedBuildInputs = [
     altair
     astor
