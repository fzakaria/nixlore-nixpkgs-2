From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macs2: rename from MACS2
Date: Fri, 09 Jun 2023 14:58:18 +0000
Message-ID: <236858.patch.33cfb4a8beb1@nixpkgs.nixlore.dev>
In-Reply-To: <236858@nixpkgs.nixlore.dev>
References: <236858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236858/commits/33cfb4a8beb12fd563522c820b5bc11eac0b5232
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/MACS2/default.nix         | 44 ------------------
 .../science/biology/macs2/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 4 files changed, 47 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/MACS2/default.nix
 create mode 100644 pkgs/applications/science/biology/macs2/default.nix

diff --git a/pkgs/applications/science/biology/MACS2/default.nix b/pkgs/applications/science/biology/MACS2/default.nix
deleted file mode 100644
index 45de439c9737..000000000000
--- a/pkgs/applications/science/biology/MACS2/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, python3, fetchPypi }:
-
-python3.pkgs.buildPythonPackage rec {
-  pname = "MACS2";
-  version = "2.2.8";
-  format = "pyproject";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-KgpDasidj4yUoeQQaQA3dg5eN5Ka1xnFRpbnTvhKmOA=";
-  };
-
-  postPatch = ''
-    # prevent setup.py from installing numpy
-    substituteInPlace setup.py \
-      --replace "subprocess.call([sys.executable, \"-m\", 'pip', 'install', f'numpy{numpy_requires}'],cwd=cwd)" "0"
-  '';
-
-  nativeBuildInputs = with python3.pkgs; [
-    cython
-    setuptools
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [ numpy ];
-
-  nativeCheckInputs = [
-    python3.pkgs.unittestCheckHook
-  ];
-
-  unittestFlagsArray = [
-    "-s"
-    "test"
-  ];
-
-  pythonImportsCheck = [ "MACS2" ];
-
-  meta = with lib; {
-    description = "Model-based Analysis for ChIP-Seq";
-    homepage = "https://github.com/macs3-project/MACS/";
-    changelog = "https://github.com/macs3-project/MACS/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ gschwartz ];
-  };
-}
diff --git a/pkgs/applications/science/biology/macs2/default.nix b/pkgs/applications/science/biology/macs2/default.nix
new file mode 100644
index 000000000000..934da2e8ab61
--- /dev/null
+++ b/pkgs/applications/science/biology/macs2/default.nix
@@ -0,0 +1,45 @@
+{ lib, python3, fetchPypi }:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "macs2";
+  version = "2.2.8";
+  format = "pyproject";
+
+  src = fetchPypi {
+    pname = lib.toUpper pname;
+    inherit version;
+    hash = "sha256-KgpDasidj4yUoeQQaQA3dg5eN5Ka1xnFRpbnTvhKmOA=";
+  };
+
+  postPatch = ''
+    # prevent setup.py from installing numpy
+    substituteInPlace setup.py \
+      --replace "subprocess.call([sys.executable, \"-m\", 'pip', 'install', f'numpy{numpy_requires}'],cwd=cwd)" "0"
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [
+    cython
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [ numpy ];
+
+  nativeCheckInputs = [
+    python3.pkgs.unittestCheckHook
+  ];
+
+  unittestFlagsArray = [
+    "-s"
+    "test"
+  ];
+
+  pythonImportsCheck = [ "MACS2" ];
+
+  meta = with lib; {
+    description = "Model-based Analysis for ChIP-Seq";
+    homepage = "https://github.com/macs3-project/MACS/";
+    changelog = "https://github.com/macs3-project/MACS/releases/tag/v${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ gschwartz ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f4b9a0acc667..02731ce6a429 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1021,6 +1021,7 @@ mapAliases ({
   ### M ###
 
   m3d-linux = throw "'m3d-linux' has been renamed to/replaced by 'm33-linux'"; # Converted to throw 2022-02-22
+  MACS2 = macs2; # Added 2023-06-12
   mail-notification = throw "mail-notification has been removed from nixpkgs, as it's unmaintained and has dependencies on old gnome libraries we want to remove"; # Added 2021-08-21
   mailpile = throw "mailpile was removed from nixpkgs, as it is stuck on python2"; # Added 2022-01-12
   man_db = throw "'man_db' has been renamed to/replaced by 'man-db'"; # Converted to throw 2022-02-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4572d00ca157..16e68fc1f811 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37792,7 +37792,7 @@ with pkgs;
 
   macse = callPackage ../applications/science/biology/macse { };
 
-  MACS2 = callPackage ../applications/science/biology/MACS2 { };
+  macs2 = callPackage ../applications/science/biology/macs2 { };
 
   mafft = callPackage ../applications/science/biology/mafft { };
 
