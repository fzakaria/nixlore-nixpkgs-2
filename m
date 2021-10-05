From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] annotator: init at 1.0.0
Date: Tue, 05 Oct 2021 16:46:17 +0000
Message-ID: <140643.patch.82bd9b7c8bd2@nixpkgs.nixlore.dev>
In-Reply-To: <140643@nixpkgs.nixlore.dev>
References: <140643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140643/commits/82bd9b7c8bd24cd215986ff3b449967ea205ca30
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/annotator/default.nix            | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/applications/graphics/annotator/default.nix

diff --git a/pkgs/applications/graphics/annotator/default.nix b/pkgs/applications/graphics/annotator/default.nix
new file mode 100644
index 000000000000..4836923f5306
--- /dev/null
+++ b/pkgs/applications/graphics/annotator/default.nix
@@ -0,0 +1,91 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  vala,
+  meson,
+  ninja,
+  pkg-config,
+  pantheon,
+  gettext,
+  wrapGAppsHook,
+  python3,
+  shared-mime-info,
+  gtk3,
+  glib,
+  libgee,
+  libhandy,
+  libxml2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "Annotator";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "phase1geo";
+    repo = pname;
+    rev = version;
+    sha256 = "zJRnr0Gb4GGfMKExvu6pvMNmM1VVO7brl3bcCU+ldqY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+    gettext
+    wrapGAppsHook
+    python3
+    glib # for glib-compile-schemas
+    shared-mime-info # for update-mime-database
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    pantheon.granite
+    libhandy
+    libgee
+    libxml2
+  ];
+
+  postPatch = ''
+    patchShebangs meson/post_install.py
+
+    # https://github.com/phase1geo/Annotator/pull/20
+    substituteInPlace data/com.github.phase1geo.annotator.gresource.xml \
+      --replace "sticker_images/icons8_cup" "sticker_icons8_cup"
+  '';
+
+  postInstall = ''
+    # These icons are not defined in icon-naming-spec so they are not widely available.
+    # Let’s include those from Pantheon as a fallback.
+    nonStandardIcons=(
+      actions/24/document-export.svg
+      actions/24/format-text-highlight.svg
+      actions/symbolic/image-crop-symbolic.svg
+    )
+    for icon in "''${nonStandardIcons[@]}"; do
+      # elementary has a different layout from hicolor icon theme.
+      targetIcon=$(echo "$icon" | sed -E "s#^actions/24/#24x24/actions/#;s#^actions/symbolic/#16x16/actions/#")
+      mkdir -p "$(dirname "$out/share/icons/hicolor/$targetIcon")"
+      ln -s "${pantheon.elementary-icon-theme}/share/icons/elementary/$icon" "$out/share/icons/hicolor/$targetIcon"
+    done
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = pname;
+    };
+  };
+
+  meta = with lib; {
+    description = "Image annotation for Elementary OS";
+    homepage = "https://github.com/phase1geo/Annotator";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 972f01b4f6cb..4450bdd9ebbe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23420,6 +23420,8 @@ with pkgs;
 
   animbar = callPackage ../applications/graphics/animbar { };
 
+  annotator = callPackage ../applications/graphics/annotator { };
+
   antfs-cli = callPackage ../applications/misc/antfs-cli {};
 
   antimony = libsForQt514.callPackage ../applications/graphics/antimony {};
