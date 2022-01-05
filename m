From: "Peng Mei Yu" <pmy@xqzp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pymusic-dl: init at 3.0.1
Date: Wed, 05 Jan 2022 06:05:36 +0000
Message-ID: <153564.patch.9f3e9dc6c237@nixpkgs.nixlore.dev>
In-Reply-To: <153564@nixpkgs.nixlore.dev>
References: <153564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153564/commits/9f3e9dc6c237af86ce20e03e7eaf48011c6dbebc
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/pymusic-dl/default.nix | 38 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/audio/pymusic-dl/default.nix

diff --git a/pkgs/tools/audio/pymusic-dl/default.nix b/pkgs/tools/audio/pymusic-dl/default.nix
new file mode 100644
index 000000000000..38a1a753f2ff
--- /dev/null
+++ b/pkgs/tools/audio/pymusic-dl/default.nix
@@ -0,0 +1,38 @@
+{ lib, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pymusic-dl";
+  version = "3.0.1";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    hash = "sha256-A/cBv7TIZX3Vhua3HNwV5sbQmk/DrePm9qykV9X9Rko=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    prettytable
+    pycryptodome
+    requests
+  ];
+
+  checkInputs = [ python3Packages.pytestCheckHook ];
+
+  # These tests require internet access.
+  disabledTestPaths = [
+    "tests/test_addon_baidu.py"
+    "tests/test_addon_kugou.py"
+    "tests/test_addon_netease.py"
+    "tests/test_addon_qq.py"
+    "tests/test_addon_xiami.py"
+    "tests/test_song.py"
+    "tests/test_source.py"
+  ];
+
+  meta = with lib; {
+    description = "Search and download music from multiple sources";
+    homepage = "https://github.com/0xHJK/music-dl";
+    maintainers = with maintainers; [ pmy ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4a599c7c177..f923a81781a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1025,6 +1025,8 @@ with pkgs;
 
   pferd = callPackage ../tools/misc/pferd {};
 
+  pymusic-dl = callPackage ../tools/audio/pymusic-dl { };
+
   qflipper = callPackage ../tools/misc/qflipper { };
 
   quich = callPackage ../tools/misc/quich { } ;
