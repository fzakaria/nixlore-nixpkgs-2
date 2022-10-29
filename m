From: "Kevin Kandlbinder" <kevin@kevink.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.portolan: init at 1.0.1
Date: Sat, 29 Oct 2022 13:19:34 +0000
Message-ID: <198459.patch.faab4de1db01@nixpkgs.nixlore.dev>
In-Reply-To: <198459@nixpkgs.nixlore.dev>
References: <198459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198459/commits/faab4de1db01dd74eaca6948a23c04c20d97aebe
X-GitHub-Login: Unkn0wnCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a requirement for map-machine.
---
 .../python-modules/portolan/default.nix       | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/portolan/default.nix

diff --git a/pkgs/development/python-modules/portolan/default.nix b/pkgs/development/python-modules/portolan/default.nix
new file mode 100644
index 000000000000..40fc26225f9b
--- /dev/null
+++ b/pkgs/development/python-modules/portolan/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, isPy3k
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "portolan";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "fitnr";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-zKloFO7uCLkqgayxC11JRfMpNxIR+UkT/Xabb9AH8To=";
+  };
+
+  pythonImportsCheck = [ "portolan" ];
+
+  # has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/fitnr/portolan";
+    license = licenses.gpl3;
+    description = "Convert between compass points and degrees";
+    maintainers = with maintainers; [ kevink ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4714ffe9a52..4df497373284 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7168,6 +7168,8 @@ self: super: with self; {
 
   portend = callPackage ../development/python-modules/portend { };
 
+  portolan = callPackage ../development/python-modules/portolan { };
+
   portpicker = callPackage ../development/python-modules/portpicker { };
 
   posix_ipc = callPackage ../development/python-modules/posix_ipc { };
