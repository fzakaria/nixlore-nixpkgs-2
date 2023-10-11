From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtcqs: init at 0.6.2
Date: Wed, 11 Oct 2023 05:57:24 +0000
Message-ID: <260371.patch.75bc05018a71@nixpkgs.nixlore.dev>
In-Reply-To: <260371@nixpkgs.nixlore.dev>
References: <260371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260371/commits/75bc05018a71185f5419834888b81c7026ff60e0
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtcqs/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/rt/rtcqs/package.nix

diff --git a/pkgs/by-name/rt/rtcqs/package.nix b/pkgs/by-name/rt/rtcqs/package.nix
new file mode 100644
index 000000000000..ec280120659a
--- /dev/null
+++ b/pkgs/by-name/rt/rtcqs/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchPypi,
+  python3,
+}:
+
+let
+  pname = "rtcqs";
+  version = "0.6.2";
+in
+python3.pkgs.buildPythonApplication {
+  inherit pname version;
+  pyproject = true;
+
+  disabled = python3.pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-DfeV9kGhdMf6hZ1iNJ0L3HUn7m8c1gRK5cjtJNUAvJI=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+  dependencies = with python3.pkgs; [
+    tkinter
+    pysimplegui
+  ];
+
+  meta = with lib; {
+    description = "Utility to analyze and detect Linux audio bottlenecks on your system";
+    homepage = "https://codeberg.org/rtcqs/rtcqs";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jfvillablanca ];
+    mainProgram = "rtcqs";
+  };
+}
