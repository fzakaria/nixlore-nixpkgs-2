From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memorado: init at 0.3
Date: Tue, 11 Jul 2023 10:21:36 +0000
Message-ID: <242804.patch.b6a4ffcfe60d@nixpkgs.nixlore.dev>
In-Reply-To: <242804@nixpkgs.nixlore.dev>
References: <242804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242804/commits/b6a4ffcfe60d4d5f415680e697d84d3f7a15d1e0
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memorado/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/me/memorado/package.nix

diff --git a/pkgs/by-name/me/memorado/package.nix b/pkgs/by-name/me/memorado/package.nix
new file mode 100644
index 000000000000..e7282d01d90e
--- /dev/null
+++ b/pkgs/by-name/me/memorado/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, gtk4
+, pkg-config
+, libadwaita
+, blueprint-compiler
+, python3
+, desktop-file-utils
+, gobject-introspection
+, wrapGAppsHook4
+}:
+
+stdenv.mkDerivation rec {
+  pname = "memorado";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    owner = "wbernard";
+    repo = "Memorado";
+    rev = "refs/tags/${version}";
+    hash = "sha256-bArcYUHSfpjYsySGZco4fmb6bKRFtG6efhzNSqUROX0=";
+  };
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    (python3.withPackages (ps: with ps; [
+      pygobject3
+    ]))
+  ];
+
+  meta = with lib; {
+    description = "Simple and clean flashcard memorizing app";
+    homepage = "https://github.com/wbernard/Memorado";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ onny ];
+  };
+}
