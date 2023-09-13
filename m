From: "mib" <mib@mib.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nitrokey-app2: init at 2.1.2
Date: Wed, 13 Sep 2023 10:34:19 +0000
Message-ID: <254924.patch.446c9292eb43@nixpkgs.nixlore.dev>
In-Reply-To: <254924@nixpkgs.nixlore.dev>
References: <254924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254924/commits/446c9292eb4398a338244926f3c561a68f4434f7
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nitrokey-app2/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/security/nitrokey-app2/default.nix

diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
new file mode 100644
index 000000000000..387fc7f38d2d
--- /dev/null
+++ b/pkgs/tools/security/nitrokey-app2/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchFromGitHub
+, python3
+, version ? "2.1.2"
+, hash ? "sha256-VyhIFNXxH/FohgjhBeZXoQYppP7PEz+ei0qzsWz1xhk="
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "nitrokey-app2";
+  inherit version;
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Nitrokey";
+    repo = "nitrokey-app2";
+    rev = "v${version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.flit-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pyudev
+    pyqt5
+    pyqt5-stubs
+    qt-material
+    pynitrokey
+  ];
+
+  meta = with lib; {
+    description = "Provides extra functionality for the Nitrokey 3";
+    longDescription = ''
+       This application allows to manage Nitrokey 3 devices. To manage
+       Nitrokey Pro and Nitrokey Storage devices, use the older Nitrokey App.
+    '';
+    homepage = "https://github.com/Nitrokey/nitrokey-app";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mib ];
+    mainProgram = "nitrokeyapp";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3349c0fb23c6..c003a77451cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41837,6 +41837,8 @@ with pkgs;
 
   nitrokey-app = libsForQt5.callPackage ../tools/security/nitrokey-app { };
 
+  nitrokey-app2 = libsForQt5.callPackage ../tools/security/nitrokey-app2 { };
+
   fpm2 = callPackage ../tools/security/fpm2 { };
 
   simplenote = callPackage ../applications/misc/simplenote { };
