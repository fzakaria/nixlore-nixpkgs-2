From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pix: init at 2.1.1
Date: Wed, 12 Jan 2022 11:50:13 +0000
Message-ID: <154750.patch.b2c6a19c1e8f@nixpkgs.nixlore.dev>
In-Reply-To: <154750@nixpkgs.nixlore.dev>
References: <154750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154750/commits/b2c6a19c1e8ff231ca5dcaad543685649384450c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/pix/default.nix | 73 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/graphics/pix/default.nix

diff --git a/pkgs/applications/graphics/pix/default.nix b/pkgs/applications/graphics/pix/default.nix
new file mode 100644
index 000000000000..8892c881221d
--- /dev/null
+++ b/pkgs/applications/graphics/pix/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, mkDerivation
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, applet-window-buttons
+, karchive
+, kcoreaddons
+, ki18n
+, kio
+, kirigami2
+, mauikit
+, mauikit-filebrowsing
+, mauikit-imagetools
+, qtmultimedia
+, qtquickcontrols2
+, qtlocation
+, exiv2
+, kquickimageedit
+, fetchpatch
+}:
+
+mkDerivation rec {
+  pname = "pix";
+  version = "2.1.1";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "maui";
+    repo = "pix";
+    rev = "b33423213703a1e899f8a4b088737778b715a36a";
+    sha256 = "sha256-RR32q2LMr9YWylUaY+c9zFLm97eMPP9OFj15EpWmtXo=";
+  };
+
+  patches = [
+    # Fix build error. Commit which fixes this issue appeared afer
+    # version 2.1.1 but should be fixed in later versions
+    # https://invent.kde.org/maui/pix/-/commit/4c77aba5fc02e085d88e4182f353140cd57acef2
+    (fetchpatch {
+      url = "https://invent.kde.org/maui/pix/-/commit/4c77aba5fc02e085d88e4182f353140cd57acef2.patch";
+      sha256 = "sha256-pNRnvjUiJ2cRhKk1wLl+keK48k2pIW5kl4dNFu0ngQg=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    applet-window-buttons
+    karchive
+    kcoreaddons
+    ki18n
+    kio
+    kirigami2
+    mauikit
+    mauikit-filebrowsing
+    mauikit-imagetools
+    qtmultimedia
+    qtquickcontrols2
+    qtlocation
+    exiv2
+    kquickimageedit
+  ];
+
+  meta = with lib; {
+    description = "Image gallery application";
+    homepage = "https://invent.kde.org/maui/pix";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9331260436c4..5084191b2450 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27033,6 +27033,8 @@ with pkgs;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
+  pix = libsForQt5.callPackage ../applications/graphics/pix { };
+
   pixel2svg = python310Packages.callPackage ../tools/graphics/pixel2svg { };
 
   pixelnuke = callPackage ../applications/graphics/pixelnuke { };
