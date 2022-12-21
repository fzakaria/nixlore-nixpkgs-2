From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libsForQt5.qtmir: init at unstable-2022-12-18
Date: Wed, 21 Dec 2022 09:25:58 +0000
Message-ID: <207080.patch.a9540e1e3f72@nixpkgs.nixlore.dev>
In-Reply-To: <207080@nixpkgs.nixlore.dev>
References: <207080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207080/commits/a9540e1e3f72129f88087d35299c4e5259d89ab6
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtmir/default.nix | 50 ++++++++++++++++++++
 pkgs/top-level/qt5-packages.nix              |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/libraries/qtmir/default.nix

diff --git a/pkgs/development/libraries/qtmir/default.nix b/pkgs/development/libraries/qtmir/default.nix
new file mode 100644
index 000000000000..7c1a65742890
--- /dev/null
+++ b/pkgs/development/libraries/qtmir/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, pkgs
+, mkDerivation
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, qtsensors
+, mir
+, libuuid
+#, mirclient
+, process-cpp
+}:
+
+mkDerivation rec {
+  pname = "qtmir";
+  version = "unstable-2022-12-18";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "ubports";
+    repo = "development/core/qtmir";
+    rev = "c395da87c5b8a4ce75a0ec18c7475bcb007c26f5";
+    sha256 = "sha256-NQ4QcYYHdKr1qrSncPOGvEVpQu7AfU+S40p6ViIGgeI=";
+  };
+
+  postPatch = ''
+    sed -i '/mirclient/d' CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    qtsensors
+    mir
+    libuuid
+    #mirclient
+    process-cpp
+  ];
+
+  meta = with lib; {
+    description = "Mir backed compositor using qt";
+    homepage = "https://gitlab.com/ubports/development/core/qtmir";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ onny ];
+  };
+
+}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index f8139b7dab52..bdf4f1ddc690 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -208,6 +208,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
     inherit (pkgs.darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
+  qtmir = callPackage ../development/libraries/qtmir { };
+
   qtmpris = callPackage ../development/libraries/qtmpris { };
 
   qtpbfimageplugin = callPackage ../development/libraries/qtpbfimageplugin { };
