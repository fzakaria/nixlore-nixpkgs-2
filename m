From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontfinder: init at 2.1.0
Date: Sun, 21 May 2023 21:36:54 +0000
Message-ID: <233307.patch.2de680918507@nixpkgs.nixlore.dev>
In-Reply-To: <233307@nixpkgs.nixlore.dev>
References: <233307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233307/commits/2de6809185070def0eaa3da51f522943bc280d88
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mmstick/fontfinder
---
 pkgs/applications/misc/fontfinder/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/misc/fontfinder/default.nix

diff --git a/pkgs/applications/misc/fontfinder/default.nix b/pkgs/applications/misc/fontfinder/default.nix
new file mode 100644
index 000000000000..f0fc3dfd3a7d
--- /dev/null
+++ b/pkgs/applications/misc/fontfinder/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cargo
+, pkg-config
+, rustPlatform
+, rustc
+, wrapGAppsHook
+, gdk-pixbuf
+, gtk3
+, libsoup_3
+, webkitgtk_4_1
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fontfinder";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mmstick";
+    repo = "fontfinder";
+    rev = version;
+    hash = "sha256-C4KqEdqToVnPXFPWvNkl/md9L2W4NxRd5jvZ4E7CtfA=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-PXO8E41KHPNOR527gs2vM3J9JMG0PWi8Eg/13UCkr3U=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustc
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    gtk3
+    libsoup_3
+    webkitgtk_4_1
+  ];
+
+  makeFlags = [
+    "prefix=$(out)"
+  ];
+
+  meta = with lib; {
+    description = "GTK application for browsing and installing fonts from Google's font archive";
+    homepage = "https://github.com/mmstick/fontfinder";
+    changelog = "https://github.com/mmstick/fontfinder/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "fontfinder-gtk";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0105c2f966d2..c7e76b78845b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30339,6 +30339,8 @@ with pkgs;
 
   font-manager = callPackage ../applications/misc/font-manager { };
 
+  fontfinder = callPackage ../applications/misc/fontfinder { };
+
   fontpreview = callPackage ../applications/misc/fontpreview { };
 
   fossil = callPackage ../applications/version-management/fossil {
