From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] python3Packages.colcon-common-extensions: init at 0.2.1
Date: Mon, 06 Dec 2021 19:46:13 +0000
Message-ID: <149113.patch.5ee464c3f3c6@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/5ee464c3f3c655f6ddfa7d07a6a087d15884bdfc
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-common-extensions/default.nix      | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++-
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/colcon-common-extensions/default.nix

diff --git a/pkgs/development/python-modules/colcon-common-extensions/default.nix b/pkgs/development/python-modules/colcon-common-extensions/default.nix
new file mode 100644
index 000000000000..c2ebf340a26b
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-common-extensions/default.nix
@@ -0,0 +1,24 @@
+{ lib, fetchgit, buildPythonPackage, colcon-argcomplete, colcon-bash, colcon-cd, colcon-cmake, colcon-core, colcon-defaults, colcon-devtools, colcon-library-path, colcon-metadata, colcon-notification, colcon-output, colcon-package-information, colcon-package-selection, colcon-parallel-executor, colcon-powershell, colcon-python-setup-py, colcon-recursive-crawl, colcon-ros, colcon-test-result, colcon-zsh }:
+
+buildPythonPackage rec {
+  pname = "colcon-common-extensions";
+  version = "0.2.1";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-common-extensions.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "IK9vsCa1xor5Ztas2ZH1GU06OLHu7U92R5W4kynJQCc=";
+  };
+
+  propagatedBuildInputs = [ colcon-argcomplete colcon-bash colcon-cd colcon-cmake colcon-core colcon-defaults colcon-devtools colcon-library-path colcon-metadata colcon-notification colcon-output colcon-package-information colcon-package-selection colcon-parallel-executor colcon-powershell colcon-python-setup-py colcon-recursive-crawl colcon-ros colcon-test-result colcon-zsh ];
+
+  # There are no tests.
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-common-extensions";
+    description = "A meta package aggregating colcon-core as well as a set of common extensions.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 631c9b3c6c8f..4c64e8c94338 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1684,7 +1684,9 @@ in {
   colcon-cd = callPackage ../development/python-modules/colcon-cd { };
 
   colcon-cmake = callPackage ../development/python-modules/colcon-cmake { };
-  
+
+  colcon-common-extensions = callPackage ../development/python-modules/colcon-common-extensions { };
+
   colcon-core = callPackage ../development/python-modules/colcon-core { };
 
   colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
