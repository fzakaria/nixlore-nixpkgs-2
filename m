From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cask-server: init at 0.5.6
Date: Mon, 12 Dec 2022 16:18:12 +0000
Message-ID: <205800.patch.7201151ad305@nixpkgs.nixlore.dev>
In-Reply-To: <205800@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800/commits/7201151ad305c35048bb2eee149a12e8bcf32f11
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/cask-server/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/misc/cask-server/default.nix

diff --git a/pkgs/applications/misc/cask-server/default.nix b/pkgs/applications/misc/cask-server/default.nix
new file mode 100644
index 000000000000..8a237a14bded
--- /dev/null
+++ b/pkgs/applications/misc/cask-server/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, pkgs
+, mkDerivation
+, fetchFromGitHub
+, cmake
+, extra-cmake-modules
+}:
+
+mkDerivation rec {
+  pname = "cask-server";
+  version = "0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "Nitrux";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-/dDrJcyp6+r6G3E0KPOEH0hEY9C5XIg1z2gRZV3GZcg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  meta = with lib; {
+    description = "Public server and API to interface with Cask features";
+    homepage = "https://github.com/Nitrux/cask-server";
+    license = with licenses; [
+      bsd2
+      lgpl21Plus
+      cc0
+    ];
+    maintainers = with maintainers; [ onny ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af5d1f1f7ad8..f45b163c89a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6000,6 +6000,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
+  cask-server = libsForQt5.callPackage ../applications/misc/cask-server { };
+
   code-browser-qt = libsForQt5.callPackage ../applications/editors/code-browser { withQt = true; };
   code-browser-gtk2 = callPackage ../applications/editors/code-browser { withGtk2 = true; };
   code-browser-gtk = callPackage ../applications/editors/code-browser { withGtk3 = true; };
