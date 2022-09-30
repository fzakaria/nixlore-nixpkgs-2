From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fm: init at unstable-2022-06-08
Date: Fri, 30 Sep 2022 15:47:53 +0000
Message-ID: <193730.patch.768be32da303@nixpkgs.nixlore.dev>
In-Reply-To: <193730@nixpkgs.nixlore.dev>
References: <193730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193730/commits/768be32da30380f69f28438bf64e644b500e148f
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/file-managers/fm/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/file-managers/fm/default.nix

diff --git a/pkgs/applications/file-managers/fm/default.nix b/pkgs/applications/file-managers/fm/default.nix
new file mode 100644
index 000000000000..ec3b376cad7a
--- /dev/null
+++ b/pkgs/applications/file-managers/fm/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkgs,
+  libpanel
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "fm";
+  version = "unstable-2022-06-08";
+
+  src = fetchFromGitHub {
+    owner = "euclio";
+    repo = pname;
+    rev = "3b78759dacdd5e5a375a3046bc4f41027388affe";
+    sha256 = "sha256-NRHhuwcIAuYcHm05uRojeDOYzdsGW9JxLik69p4DA5M=";
+  };
+
+  cargoSha256 = "sha256-su1SWjXG9/h6BU7/pnP4fJ7+MpVqVN8cBZphDjfNoTU=";
+
+  buildInputs = with pkgs; [
+    glib
+    libpanel
+    libadwaita
+    gtksourceview5
+    gtk4
+  ];
+  nativeBuildInputs = with pkgs; [
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "Small, general purpose file manager built with GTK4";
+    homepage = "https://github.com/euclio/fm";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d58ecb7625b5..78ac77e94831 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1747,6 +1747,8 @@ with pkgs;
     inherit (qt5) wrapQtAppsHook;
   };
 
+  fm = callPackage ../applications/file-managers/fm { };
+
   joshuto = callPackage ../applications/file-managers/joshuto {
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration Foundation;
   };
