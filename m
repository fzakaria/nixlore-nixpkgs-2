From: "wchresta" <34962284+wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aplwrap: init at version 2.4
Date: Wed, 19 Jan 2022 18:49:46 +0000
Message-ID: <155700.patch.e5a88f27e460@nixpkgs.nixlore.dev>
In-Reply-To: <155700@nixpkgs.nixlore.dev>
References: <155700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155700/commits/e5a88f27e460b1521f366421763cad9a399a4a37
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/aplwrap/default.nix | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/applications/editors/aplwrap/default.nix

diff --git a/pkgs/applications/editors/aplwrap/default.nix b/pkgs/applications/editors/aplwrap/default.nix
new file mode 100644
index 000000000000..82fd5bf7ae64
--- /dev/null
+++ b/pkgs/applications/editors/aplwrap/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, lib
+, autoreconfHook
+, fetchFromGitHub
+, gnuapl
+, gsettings-desktop-schemas
+, gtk3
+, makeWrapper
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "aplwrap";
+  version = "2.4";
+
+  srcs = [
+    (fetchFromGitHub {
+      owner = "ChrisMoller";
+      repo = "aplwrap";
+      rev = "773228a8107a0850bf0589cda234cb538b163818";
+      hash = "sha256-gvajdcU+ZXe5X9S/jnU5C8tkE9yFBd3g7JF4UQttgCk=";
+    })
+    # aplwrap requires gnuapl sources to compile
+    gnuapl.src
+  ];
+
+  # Because we have multple sources, we need to tell nix where
+  # the build should be based out of
+  sourceRoot = "source";
+
+  # Do not make this target since all it does is to run fc-cache,
+  # which we don't need and also leads to errors.
+  preConfigurePhases = [ "removeInstallDataHook" ];
+  removeInstallDataHook = ''
+    substituteInPlace Makefile.am \
+      --replace 'fc-cache' 'echo skipping fc-cache'
+  '';
+
+  preBuildPhases = [ "patchBuildInfo" ];
+  patchBuildInfo = ''
+    patchShebangs src/buildinfo
+  '';
+
+  nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper ];
+  buildInputs = [ gnuapl gtk3 gsettings-desktop-schemas ];
+
+  # Because aplwrap starts the apl binary using "apl", we need to add gnuapl
+  # to path in the context of aplwrap
+  # We need to set XDG_DATA_DIRS the error
+  # 'No GSettings schemas are installed on the system' when changing settings
+  postInstall = ''
+    wrapProgram "$out/bin/aplwrap" \
+      --suffix XDG_DATA_DIRS ':' "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}" \
+      --suffix PATH ':' "${gnuapl}/bin"
+  '';
+
+  meta = {
+    description = "A GTK+-based wrapper for GNU APL";
+    homepage = "https://github.com/ChrisMoller/aplwrap";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ wchresta ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c37f80b8f15..6eda8da197cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1262,6 +1262,8 @@ with pkgs;
 
   apfsprogs = callPackage ../tools/filesystems/apfsprogs { };
 
+  aplwrap = callPackage ../applications/editors/aplwrap { };
+
   apk-tools = callPackage ../tools/package-management/apk-tools {
     lua = lua5_3;
   };
