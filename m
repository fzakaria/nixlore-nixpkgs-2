From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.log-symbols: init at 0.0.14
Date: Sat, 14 Nov 2020 21:10:08 +0000
Message-ID: <103841.patch.fa69633f478c@nixpkgs.nixlore.dev>
In-Reply-To: <103841@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841/commits/fa69633f478cb939be9ce2f66fd21031b3b1acb2
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f134c91f81d52584ce963aea3f38448004c3efc)
---
 .../python-modules/log-symbols/default.nix    | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/log-symbols/default.nix

diff --git a/pkgs/development/python-modules/log-symbols/default.nix b/pkgs/development/python-modules/log-symbols/default.nix
new file mode 100644
index 000000000000..e08d45da8a7c
--- /dev/null
+++ b/pkgs/development/python-modules/log-symbols/default.nix
@@ -0,0 +1,27 @@
+{ lib, fetchPypi, buildPythonPackage, colorama, isPy27 }:
+
+buildPythonPackage rec {
+  pname = "log_symbols";
+  version = "0.0.14";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "zwu8b+Go5T8NF0pxa8YlxPhwQ8wh61XdinQM/iJoBVY=";
+  };
+
+  propagatedBuildInputs = [ colorama ];
+
+  # tries to use /homeless-shelter to mimic container usage, etc
+  doCheck = false;
+
+  pythonImportsCheck = [ "log_symbols" ];
+
+  meta = with lib; {
+    description = "Colored symbols for various log levels";
+    homepage    = "https://github.com/manrajgrover/py-log-symbols";
+    license     = licenses.mit;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ freezeboy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80f5f6cab1c3..2215e28f967c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3612,6 +3612,8 @@ in {
 
   logster = callPackage ../development/python-modules/logster { };
 
+  log-symbols = callPackage ../development/python-modules/log-symbols { };
+
   loguru = callPackage ../development/python-modules/loguru { };
 
   logutils = callPackage ../development/python-modules/logutils { };
