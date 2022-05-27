From: "B Cohen" <brian.cohen.88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Create default.nix
Date: Fri, 27 May 2022 00:48:45 +0000
Message-ID: <174827.patch.079eac855db3@nixpkgs.nixlore.dev>
In-Reply-To: <174827@nixpkgs.nixlore.dev>
References: <174827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174827/commits/079eac855db3d4e1494ffa99338b70fe011df812
X-GitHub-Login: NOTtheMessiah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/gnote/default.nix | 43 ++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/applications/office/gnote/default.nix

diff --git a/pkgs/applications/office/gnote/default.nix b/pkgs/applications/office/gnote/default.nix
new file mode 100644
index 000000000000..60775b3de2e4
--- /dev/null
+++ b/pkgs/applications/office/gnote/default.nix
@@ -0,0 +1,43 @@
+#{ stdenv, lib, meson }: 
+with import <nixpkgs> {};
+stdenv.mkDerivation rec {
+  pname = "gnote";
+  version = "42.0";
+
+  src = pkgs.fetchurl {
+    url = "https://gitlab.gnome.org/GNOME/gnote/-/archive/${version}/gnote-${version}.tar.gz";
+    sha256 = "1W1zGNwoM3ea2SCQwC7kpRSUS6n0sAY23Fiffny32k8=";
+  };
+
+  buildInputs = [
+    glib
+    gtkmm3
+    gtk3
+    gspell
+    libxml2
+    libxslt
+    libuuid
+    libsecret
+    desktop-file-utils
+  ];
+
+  nativeBuildInputs = [
+      pkg-config
+      meson
+      ninja
+      gettext
+      wrapGAppsHook
+      docbook_xsl
+      python3
+      itstool
+      yelp-tools
+    ];
+
+  meta = with lib; {
+    homepage = "https://wiki.gnome.org/Apps/Gnote";
+    description = "A note taking application";
+    maintainers = [ maintainers.notthemessiah ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
