From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fcitx5-sayura: init at 5.0.8
Date: Thu, 10 Aug 2023 08:46:32 +0000
Message-ID: <248318.patch.223a4c0414bc@nixpkgs.nixlore.dev>
In-Reply-To: <248318@nixpkgs.nixlore.dev>
References: <248318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248318/commits/223a4c0414bccedd544deb1610848f57b4e6838e
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inputmethods/fcitx5/fcitx5-sayura.nix     | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-sayura.nix

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-sayura.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-sayura.nix
new file mode 100644
index 000000000000..c17752a501b6
--- /dev/null
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-sayura.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  extra-cmake-modules,
+  gettext,
+  fcitx5,
+}:
+stdenv.mkDerivation rec {
+  pname = "fcitx5-sayura";
+  version = "5.0.8";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-WhRGpiD2nNfXXycowS3isL4Gg1BFcX75Xqby7oBxSos=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    gettext
+  ];
+
+  buildInputs = [
+    fcitx5
+  ];
+
+  meta = with lib; {
+    description = "Sayura support for Fcitx5";
+    homepage = "https://github.com/fcitx/${pname}";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [pluiedev];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 418a9422a95c..b0cd2fa5b4f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7916,6 +7916,8 @@ with pkgs;
 
   fcitx5-rime = callPackage ../tools/inputmethods/fcitx5/fcitx5-rime.nix { };
 
+  fcitx5-sayura = callPackage ../tools/inputmethods/fcitx5/fcitx5-sayura.nix { };
+
   fcitx5-table-extra = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-extra.nix { };
 
   fcitx5-table-other = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-other.nix { };
