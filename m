From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workbench: init at 43.3
Date: Tue, 03 Jan 2023 12:00:05 +0000
Message-ID: <208866.patch.17de7db78367@nixpkgs.nixlore.dev>
In-Reply-To: <208866@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866/commits/17de7db78367e6255b13b5d11b2c4764155a3f0f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/workbench/default.nix | 79 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/tools/workbench/default.nix

diff --git a/pkgs/development/tools/workbench/default.nix b/pkgs/development/tools/workbench/default.nix
new file mode 100644
index 000000000000..37875cf4668d
--- /dev/null
+++ b/pkgs/development/tools/workbench/default.nix
@@ -0,0 +1,79 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, desktop-file-utils
+, vte-gtk4
+, gtksourceview5
+, gjs
+, libadwaita
+, vala
+, blueprint-compiler
+, fetchpatch
+}:
+
+stdenv.mkDerivation rec {
+  pname = "workbench";
+  version = "43.3";
+
+  src = fetchFromGitHub {
+    owner = "sonnyp";
+    repo = "Workbench";
+    rev = "v${version}";
+    hash = "sha256-T/aOOvb3DRu/T0+uFMf3sx46U5LT544NQ45TmEBnkAo=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # Do not copy files with source permissions into home directory while
+    # running Workbench, see https://github.com/sonnyp/Workbench/pull/188
+    (fetchpatch {
+      url = "https://github.com/sonnyp/Workbench/commit/c553f932c952057674c3333e4af84044153b76d7.patch";
+      hash = "sha256-pFj2LvqJE7uGhCYs6GL2a7tj4n2BBoKcPzD1K1JZ3Rs=";
+      name = "do-not-copy-source-perms.patch";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace src/meson.build --replace "/app/bin/blueprint-compiler" "blueprint-compiler"
+    substituteInPlace troll/gjspack/bin/gjspack \
+      --replace "#!/usr/bin/env -S gjs -m" "#!${gjs}/bin/gjs -m"
+  '';
+
+  preFixup = ''
+    # https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-341793501
+    sed -e '2iimports.package._findEffectiveEntryPointName = () => "re.sonny.Workbench"' \
+      -i $out/bin/re.sonny.Workbench
+    gappsWrapperArgs+=(--prefix PATH : $out/bin)
+  '';
+
+  dontPatchShebangs = true;
+
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    gjs
+    gtksourceview5
+    libadwaita
+    vte-gtk4
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Learn and prototype with GNOME technologies";
+    homepage = "https://github.com/sonnyp/Workbench";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ onny ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9713f167e427..9cc5aad1e152 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1142,6 +1142,8 @@ with pkgs;
     name = "find-xml-catalogs-hook";
   } ../build-support/setup-hooks/find-xml-catalogs.sh;
 
+  workbench = callPackage ../development/tools/workbench { };
+
   wrapGAppsHook = callPackage ../build-support/setup-hooks/wrap-gapps-hook {
     makeWrapper = makeBinaryWrapper;
   };
