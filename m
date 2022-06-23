From: "Michael Auchter" <a@phire.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] himitsu-keyring: init at 0.1.0
Date: Thu, 23 Jun 2022 15:16:13 +0000
Message-ID: <178747.patch.3897ef993c99@nixpkgs.nixlore.dev>
In-Reply-To: <178747@nixpkgs.nixlore.dev>
References: <178747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178747/commits/3897ef993c99b5c2e900b255cbd32b84e197d22e
X-GitHub-Login: auchter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/himitsu-keyring/default.nix      | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/tools/security/himitsu-keyring/default.nix

diff --git a/pkgs/tools/security/himitsu-keyring/default.nix b/pkgs/tools/security/himitsu-keyring/default.nix
new file mode 100644
index 000000000000..272aab4ff3b3
--- /dev/null
+++ b/pkgs/tools/security/himitsu-keyring/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, desktop-file-utils
+, glib
+, gobject-introspection
+, gtk3
+, gtk-layer-shell
+, libhandy
+, meson
+, ninja
+, pkg-config
+, python3
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "himitsu-keyring";
+  version = "0.1.0";
+
+  src = fetchFromSourcehut {
+    name = pname + "-src";
+    owner = "~martijnbraam";
+    repo = "keyring";
+    rev = "c4706fff5ccc72cd9e524b8cf51fd048f67ee415";
+    hash = "sha256-csNCfy2fPOO2RAOHHGiBfI+HuG2BsbLzbterE63TVqs=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    glib
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gobject-introspection
+    gtk3
+    gtk-layer-shell
+    libhandy
+    (python3.withPackages (pp: with pp; [
+      pygobject3
+    ]))
+  ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~martijnbraam/keyring/";
+    description = "Himitsu keystore frontend";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ auchter ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcf088595606..b3ac184b4c56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2409,6 +2409,8 @@ with pkgs;
 
   himitsu-firefox = callPackage ../tools/security/himitsu-firefox { };
 
+  himitsu-keyring = callPackage ../tools/security/himitsu-keyring { };
+
   hinit = haskell.lib.compose.justStaticExecutables haskellPackages.hinit;
 
   hostctl = callPackage ../tools/system/hostctl { };
