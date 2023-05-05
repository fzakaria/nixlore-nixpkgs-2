From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! python3Packages.scipy: respect blas settings
Date: Fri, 05 May 2023 15:08:35 +0000
Message-ID: <230131.patch.28355c2c6fed@nixpkgs.nixlore.dev>
In-Reply-To: <230131@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131/commits/28355c2c6fedf6587d538b62bd3e704f0e1fc730
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scipy/default.nix           | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 0541769cbef1..4df681642868 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -41,6 +41,20 @@ buildPythonPackage rec {
     ./disable-datasets-tests.patch
   ];
 
+  # The pybind11 issue seems to have already been address by 2.10.3
+  # https://github.com/pybind/pybind11/issues/4420
+  #
+  # We should update pythran
+  #
+  # Numpy is pinned at patch versions, probably as a way to choose from a set
+  # of wheels published in pypi?
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "pybind11==2.10.1" "pybind11>=2.10.3" \
+      --replace '"pythran>=0.12.0,<0.13.0",' "" \
+      --replace "numpy==" "numpy>="
+  '';
+
   nativeBuildInputs = [
     pypaBuildHook
     cython
@@ -83,10 +97,6 @@ buildPythonPackage rec {
 
   dontUsePipBuild = true;
   pypaBuildFlags = [
-    # Current release pins pybind11's patch version and ours is newer.
-    # Consider restoring build-time dependency check later
-    "--skip-dependency-check"
-
     # Skip sdist
     "--wheel"
 
