From: "P. R. d. O" <d.ol.rod@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thiefmd: init at 0.2.4
Date: Mon, 25 Oct 2021 02:30:18 +0000
Message-ID: <142806.patch.03023512770f@nixpkgs.nixlore.dev>
In-Reply-To: <142806@nixpkgs.nixlore.dev>
References: <142806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142806/commits/03023512770f49b45fe871f94c9f9cb7212911f7
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/thiefmd/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/editors/thiefmd/default.nix

diff --git a/pkgs/applications/editors/thiefmd/default.nix b/pkgs/applications/editors/thiefmd/default.nix
new file mode 100644
index 000000000000..81222ff82f10
--- /dev/null
+++ b/pkgs/applications/editors/thiefmd/default.nix
@@ -0,0 +1,48 @@
+{ lib, stdenv, fetchFromGitHub, wrapGAppsHook, cmake, desktop-file-utils, glib
+, meson, ninja, pkg-config, vala, clutter, discount, gtk3, gtksourceview4, gtkspell3
+, libarchive, libgee, libhandy, libsecret, link-grammar, webkitgtk }:
+
+stdenv.mkDerivation rec {
+  pname = "thiefmd";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "kmwallio";
+    repo = "ThiefMD";
+    rev = "v${version}-easypdf";
+    sha256 = "sha256-YN17o6GtpulxhXs+XYZLY36g9S8ggR6URNLrjs5PEoI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake desktop-file-utils glib meson wrapGAppsHook
+    ninja pkg-config vala
+  ];
+
+  buildInputs = [
+    clutter discount gtk3 gtksourceview4 gtkspell3
+    libarchive libgee libhandy libsecret link-grammar
+    webkitgtk
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  postInstall = ''
+    mv $out/share/applications/com.github.kmwallio.thiefmd.desktop \
+      $out/share/applications/thiefmd.desktop
+    substituteInPlace $out/share/applications/thiefmd.desktop \
+      --replace 'Exec=com.github.kmwallio.' Exec=$out/bin/
+
+    makeWrapper $out/bin/com.github.kmwallio.thiefmd \
+      $out/bin/thiefmd \
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/"
+  '';
+
+  meta = with lib; {
+    description = "Markdown & Fountain editor that helps with organization and management";
+    homepage = "https://thiefmd.com";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ wolfangaukang ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0596ae8b29a4..ab4f1a20cfaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9848,6 +9848,8 @@ with pkgs;
 
   thicket = callPackage ../applications/version-management/git-and-tools/thicket { };
 
+  thiefmd = callPackage ../applications/editors/thiefmd { };
+
   thin-provisioning-tools = callPackage ../tools/misc/thin-provisioning-tools {  };
 
   thinkpad-scripts = python3.pkgs.callPackage ../tools/misc/thinkpad-scripts { };
