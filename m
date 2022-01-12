From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsForQt5.mauikit-imagetools: init at 2.1.1
Date: Wed, 12 Jan 2022 11:50:14 +0000
Message-ID: <154750.patch.75d6116cc9bf@nixpkgs.nixlore.dev>
In-Reply-To: <154750@nixpkgs.nixlore.dev>
References: <154750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154750/commits/75d6116cc9bfa2b77a6c4fe908e77a61107f53e8
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/mauikit-imagetools/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/qt5-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/libraries/mauikit-imagetools/default.nix

diff --git a/pkgs/development/libraries/mauikit-imagetools/default.nix b/pkgs/development/libraries/mauikit-imagetools/default.nix
new file mode 100644
index 000000000000..243007b8d677
--- /dev/null
+++ b/pkgs/development/libraries/mauikit-imagetools/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, mkDerivation
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, kconfig
+, kio
+, mauikit
+, qtlocation
+, exiv2
+, kquickimageedit
+}:
+
+mkDerivation rec {
+  pname = "mauikit-imagetools";
+  version = "2.1.1";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "maui";
+    repo = "mauikit-imagetools";
+    rev = "v${version}";
+    hash = "sha256-oSa3Zem0s5+Q2gTmTAUlGzbVheqDZd8idO4GFCycxDg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    kconfig
+    kio
+    mauikit
+    qtlocation
+    exiv2
+    kquickimageedit
+  ];
+
+  meta = with lib; {
+    homepage = "https://invent.kde.org/maui/mauikit-imagetools";
+    description = "MauiKit Image Tools Components";
+    license = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 7629790d50d4..90ce1ccd4745 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -150,6 +150,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   mauikit-filebrowsing = callPackage ../development/libraries/mauikit-filebrowsing { };
 
+  mauikit-imagetools = callPackage ../development/libraries/mauikit-imagetools { };
+
   mauikit-texteditor = callPackage ../development/libraries/mauikit-texteditor { };
 
   mlt = callPackage ../development/libraries/mlt/qt-5.nix { };
