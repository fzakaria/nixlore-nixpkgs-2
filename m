From: "Jeremy Robinson" <jemrob6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openfortigui: init at 0.9.8-1
Date: Fri, 03 Feb 2023 06:25:37 +0000
Message-ID: <214308.patch.aa8bfd15064d@nixpkgs.nixlore.dev>
In-Reply-To: <214308@nixpkgs.nixlore.dev>
References: <214308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214308/commits/aa8bfd15064d209054c474c74e3a68e3904a58bc
X-GitHub-Login: sbbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/openfortigui/default.nix       | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/applications/networking/openfortigui/default.nix

diff --git a/pkgs/applications/networking/openfortigui/default.nix b/pkgs/applications/networking/openfortigui/default.nix
new file mode 100644
index 000000000000..743a4e1aad6b
--- /dev/null
+++ b/pkgs/applications/networking/openfortigui/default.nix
@@ -0,0 +1,52 @@
+{ stdenv
+, lib
+, git
+, libsForQt5
+, fetchgit
+}:
+
+stdenv.mkDerivation rec {
+    pname = "openfortigui";
+    version = "0.9.8-1";
+
+    src = fetchgit {
+        url = "https://github.com/theinvisible/openfortigui.git";
+        rev = "v${version}";
+        sha256 = "sha256-Lbc/SKrGx2DbIfhtqWnS81RVc1EMz8NnYEvULuL9J50=";
+        fetchSubmodules = true;
+        leaveDotGit = true;
+    };
+
+    nativeBuildInputs = [
+        libsForQt5.wrapQtAppsHook
+        git
+    ];
+    buildInputs = [
+        libsForQt5.qtbase
+        libsForQt5.qtkeychain
+    ];
+
+    preConfigure = ''
+        cd openfortigui
+        git submodule init
+        git submodule update
+    '';
+
+    buildPhase = ''
+        qmake
+        make -j4
+    '';
+
+    installPhase = ''
+        mkdir -p $out/bin
+        mv openfortigui $out/bin
+    '';
+
+    meta = with lib; {
+        description = "VPN-GUI to connect to Fortigate-Hardware, based on openfortivpn";
+        homepage = "https://github.com/theinvisible/openfortigui";
+        license = licenses.gpl3;
+        maintainers = with maintainers; [ jrrmyr ];
+        platforms = platforms.linux;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d53a39d57839..56c29d68d9a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10302,6 +10302,8 @@ with pkgs;
 
   openfpgaloader = callPackage ../development/embedded/fpga/openfpgaloader { };
 
+  openfortigui = callPackage ../applications/networking/openfortigui { };
+
   openfortivpn = callPackage ../tools/networking/openfortivpn { };
 
   opensnitch = callPackage ../tools/networking/opensnitch/daemon.nix { };
