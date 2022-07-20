From: "Matthieu Barthel" <matthieu@imatt.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clipqr: init at 1.0.0
Date: Wed, 20 Jul 2022 16:16:59 +0000
Message-ID: <182222.patch.4f010615bd29@nixpkgs.nixlore.dev>
In-Reply-To: <182222@nixpkgs.nixlore.dev>
References: <182222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182222/commits/4f010615bd29df960e6744996e4104e03697f05e
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clipqr: add myself in maintainers list

clipqr: add gpg fingerprint + fix syntax

clipqr: sort maintainer entry

clipqr: fix syntax

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>

clipqr: add strip flags

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>

clipqr: use pkg-config

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>

clipqr: fix syntax

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>

clipqr: fix syntax + remove xorg dev outputs

clipqr: misc fixes
---
 pkgs/applications/misc/clipqr/default.nix | 70 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/applications/misc/clipqr/default.nix

diff --git a/pkgs/applications/misc/clipqr/default.nix b/pkgs/applications/misc/clipqr/default.nix
new file mode 100644
index 000000000000..7a83da6222a2
--- /dev/null
+++ b/pkgs/applications/misc/clipqr/default.nix
@@ -0,0 +1,70 @@
+{ buildGoModule
+, copyDesktopItems
+, fetchFromGitLab
+, lib
+, libGL
+, libX11
+, libXcursor
+, libXext
+, libXi
+, libXinerama
+, libXrandr
+, makeDesktopItem
+, mesa
+, pkg-config
+}:
+
+buildGoModule rec {
+  pname = "clipqr";
+  version = "1.0.0";
+
+  src = fetchFromGitLab {
+    owner = "imatt-foss";
+    repo = "clipqr";
+    rev = "v${version}";
+    sha256 = "sha256-E90nTJtx4GOacu8M7oQBznnSQVDIZatibgKMZEpTUaQ=";
+  };
+
+  vendorSha256 = "5kAOSyVbvot4TX/XfRNe1/zZk6fa7pS1Dvn9nz11u3U=";
+
+  ldflags = [ "-s" "-w" ];
+
+  buildInputs = [
+    libGL
+    libX11
+    libXcursor
+    libXext
+    libXi
+    libXinerama
+    libXrandr
+    mesa
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+  ];
+
+  postInstall = ''
+    install -Dm644 icon.svg $out/share/icons/hicolor/scalable/apps/clipqr.svg
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ClipQR";
+      desktopName = "ClipQR";
+      exec = "clipqr";
+      categories = [ "Utility" ];
+      icon = "clipqr";
+      comment = "Scan QR codes on screen and from camera";
+      genericName = "ClipQR";
+    })
+  ];
+
+  meta = with lib; {
+    description = "Scan QR codes on screen and from camera, the result is in your clipboard";
+    license = licenses.mit;
+    maintainers = with maintainers; [ MatthieuBarthel ];
+    homepage = "https://gitlab.com/imatt-foss/clipqr";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4221ad132814..8ff8b6b038c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26187,6 +26187,8 @@ with pkgs;
 
   clipit = callPackage ../applications/misc/clipit { };
 
+  clipqr = callPackage ../applications/misc/clipqr { };
+
   cloud-hypervisor = callPackage ../applications/virtualization/cloud-hypervisor { };
 
   clp = callPackage ../applications/science/math/clp { };
