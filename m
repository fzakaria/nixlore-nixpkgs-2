From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.psutil-home-assistant: init at 0.0.1
Date: Sat, 10 Sep 2022 16:55:49 +0000
Message-ID: <190701.patch.3d128885cc5f@nixpkgs.nixlore.dev>
In-Reply-To: <190701@nixpkgs.nixlore.dev>
References: <190701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190701/commits/3d128885cc5fe1565ce78474ca6ad84203d8a13c
X-GitHub-Login: stnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../psutil-home-assistant/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/psutil-home-assistant/default.nix

diff --git a/pkgs/development/python-modules/psutil-home-assistant/default.nix b/pkgs/development/python-modules/psutil-home-assistant/default.nix
new file mode 100644
index 000000000000..4e248702f53c
--- /dev/null
+++ b/pkgs/development/python-modules/psutil-home-assistant/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, psutil
+, pytestCheckHook
+}:
+
+
+buildPythonPackage rec {
+  pname = "psutil-home-assistant";
+  version = "0.0.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "psutil-home-assistant";
+    rev = "refs/tags/${version}";
+    hash = "sha256-6bj1aaa/JYZFVwUAJfxISRoldgTmumCG8WrlKhkb6kM=";
+  };
+
+  propagatedBuildInputs = [
+    psutil
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/home-assistant-libs/psutil-home-assistant/releases/tag/${version}";
+    description = "Wrapper of psutil that removes reliance on globals";
+    homepage = "https://github.com/home-assistant-libs/psutil-home-assistant";
+    license = licenses.asl20;
+    maintainers = teams.home-assistant.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91e6a6591815..7b64d3225645 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7245,6 +7245,8 @@ in {
     inherit (pkgs.darwin.apple_sdk.frameworks) IOKit;
   };
 
+  psutil-home-assistant = callPackage ../development/python-modules/psutil-home-assistant { };
+
   psycopg = callPackage ../development/python-modules/psycopg { };
 
   psycopg2 = callPackage ../development/python-modules/psycopg2 { };
