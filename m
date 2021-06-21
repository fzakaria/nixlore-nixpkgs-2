From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvls: init at 0.14.3
Date: Mon, 21 Jun 2021 17:54:44 +0000
Message-ID: <127703.patch.2cb45690a232@nixpkgs.nixlore.dev>
In-Reply-To: <127703@nixpkgs.nixlore.dev>
References: <127703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127703/commits/2cb45690a232daf147b0c3c11ad32af74864107f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gvls/default.nix | 63 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/tools/gvls/default.nix

diff --git a/pkgs/development/tools/gvls/default.nix b/pkgs/development/tools/gvls/default.nix
new file mode 100644
index 000000000000..491025e03c7d
--- /dev/null
+++ b/pkgs/development/tools/gvls/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, glib
+, vala
+, jsonrpc-glib
+, json-glib
+, gtk3
+, pango
+, gtksourceview3
+, libgee
+, gobject-introspection
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gvls";
+  version = "0.14.3";
+
+  outputs = [ "out" "dev" "devdoc" ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "esodan";
+    repo = "gvls";
+    rev = "${pname}-${version}";
+    sha256 = "1brz3dxdjfww1b8npzrpzanndmy835w6fvkfydjbqz1h89myv73a";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    pango
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    gtk3
+    gtksourceview3
+    json-glib
+    jsonrpc-glib
+    libgee
+    vala
+  ];
+
+  meta = with lib; {
+    description = "Language Server Provider for Vala";
+    homepage = "https://gitlab.gnome.org/esodan/gvls";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ ethancedwards8 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4d6091c7011..9b1a692e4e9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10449,6 +10449,8 @@ in
     guile = guile_1_8;
   };
 
+  gvls = callPackage ../development/tools/gvls { };
+
   gwrap = callPackage ../development/tools/guile/g-wrap {
     guile = guile_2_0;
   };
