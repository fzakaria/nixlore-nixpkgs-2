From: "Florian Engel" <florianengel39@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] ical2orgpy: init at 0.4.0
Date: Mon, 22 May 2023 19:54:10 +0000
Message-ID: <233477.patch.77f2a209e919@nixpkgs.nixlore.dev>
In-Reply-To: <233477@nixpkgs.nixlore.dev>
References: <233477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233477/commits/77f2a209e91931ecf2fe28352dcb4a0834030c6c
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ical2orgpy/default.nix | 32 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/ical2orgpy/default.nix

diff --git a/pkgs/tools/misc/ical2orgpy/default.nix b/pkgs/tools/misc/ical2orgpy/default.nix
new file mode 100644
index 000000000000..3b1eb11594bf
--- /dev/null
+++ b/pkgs/tools/misc/ical2orgpy/default.nix
@@ -0,0 +1,32 @@
+{ lib, python3Packages, ... }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "ical2orgpy";
+  version = "0.4.0";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-7/kWW1oTSJXPJtN02uIDrFdNJ9ExKRUa3tUNA0oJSoc=";
+  };
+
+  disabled = python3Packages.pythonOlder "3.9";
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    future
+    icalendar
+    pytz
+    tzlocal
+    recurring-ical-events
+  ];
+  checkInputs = with python3Packages; [ freezegun pytest pyyaml ];
+  nativeBuildInputs = [ python3Packages.pbr ];
+
+  meta = with lib; {
+    description = "Converting ICAL file into org-mode format.";
+    homepage = "https://github.com/ical2org-py/ical2org.py";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ StillerHarpo ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01aa8b59017b..5b10ffeab9e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31667,6 +31667,8 @@ with pkgs;
 
   i810switch = callPackage ../os-specific/linux/i810switch { };
 
+  ical2orgpy = callPackage ../tools/misc/ical2orgpy { };
+
   icewm = callPackage ../applications/window-managers/icewm { };
 
   icon-library = callPackage ../applications/graphics/icon-library { };
