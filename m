From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.ripe-atlas-sagan: init at 1.3.1
Date: Sun, 21 Aug 2022 10:47:55 +0000
Message-ID: <187716.patch.168541eacad6@nixpkgs.nixlore.dev>
In-Reply-To: <187716@nixpkgs.nixlore.dev>
References: <187716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187716/commits/168541eacad64aec7b15de33b6315c075ba49c79
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ripe-atlas-sagan/default.nix              | 37 +++++++++++++++++++
 .../python-modules/ripe-atlas-sagan/update.sh |  5 +++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/ripe-atlas-sagan/default.nix
 create mode 100755 pkgs/development/python-modules/ripe-atlas-sagan/update.sh

diff --git a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
new file mode 100644
index 000000000000..c114f4e4c15c
--- /dev/null
+++ b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, python-dateutil
+, pytz
+, cryptography
+, nose
+, fetchFromGitHub }:
+buildPythonPackage rec {
+  pname = "ripe-atlas-sagan";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "RIPE-NCC";
+    repo = "ripe-atlas-sagan";
+    rev = "v${version}";
+    sha256 = "sha256-xIBIKsQvDmVBa/C8/7Wr3WKeepHaGhoXlgatXSUtWLA=";
+  };
+
+  propagatedBuildInputs = [
+    python-dateutil
+    pytz
+    cryptography
+  ];
+
+  checkInputs = [
+    nose
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "A parsing library for RIPE Atlas measurements results.";
+    homepage = "https://github.com/RIPE-NCC/ripe-atlas-sagan";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ raitobezarius ];
+  };
+}
diff --git a/pkgs/development/python-modules/ripe-atlas-sagan/update.sh b/pkgs/development/python-modules/ripe-atlas-sagan/update.sh
new file mode 100755
index 000000000000..dee0d3be35e3
--- /dev/null
+++ b/pkgs/development/python-modules/ripe-atlas-sagan/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+set -eu -o pipefail
+
+nix-update python3Packages.ripe-atlas-sagan
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 139c077a6498..aec2aa538b67 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8478,6 +8478,8 @@ in {
 
   ripe-atlas-cousteau = callPackage ../development/python-modules/ripe-atlas-cousteau { };
 
+  ripe-atlas-sagan = callPackage ../development/python-modules/ripe-atlas-sagan { };
+
   riprova = callPackage ../development/python-modules/riprova { };
 
   ripser = callPackage ../development/python-modules/ripser { };
