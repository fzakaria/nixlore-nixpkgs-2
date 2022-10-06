From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeblocksFull: 20.03 -> unstable-2023-02-12
Date: Thu, 06 Oct 2022 00:07:47 +0000
Message-ID: <194674.patch.7b8093a01a6f@nixpkgs.nixlore.dev>
In-Reply-To: <194674@nixpkgs.nixlore.dev>
References: <194674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194674/commits/7b8093a01a6f7c69fa5e3ab6f356667502c7bef9
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/codeblocks/default.nix            | 129 ++++++++++--------
 .../codeblocks/fix-clipboard-flush.patch      |  24 ----
 2 files changed, 71 insertions(+), 82 deletions(-)
 delete mode 100644 pkgs/applications/editors/codeblocks/fix-clipboard-flush.patch

diff --git a/pkgs/applications/editors/codeblocks/default.nix b/pkgs/applications/editors/codeblocks/default.nix
index 441b224ef022..9d4cac3dc12b 100644
--- a/pkgs/applications/editors/codeblocks/default.nix
+++ b/pkgs/applications/editors/codeblocks/default.nix
@@ -1,79 +1,92 @@
-{ lib, stdenv, fetchurl, fetchpatch, pkg-config, file, zip, wxGTK31, gtk3
-, contribPlugins ? false, hunspell, gamin, boost, wrapGAppsHook
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, autoconf
+, automake
+, file
+, libtool
+, pkg-config
+, wrapGAppsHook
+, zip
+, gtk3
+, wxGTK32
+, contribPlugins ? false
+, boost
+, gamin
+, hunspell
+, unstableGitUpdater
 }:
 
 stdenv.mkDerivation rec {
-  name = "${pname}-${lib.optionalString contribPlugins "full-"}${version}";
-  version = "20.03";
-  pname = "codeblocks";
+  pname = "codeblocks" + lib.optionalString contribPlugins "-full";
+  version = "unstable-2023-02-12";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/codeblocks/Sources/${version}/codeblocks-${version}.tar.xz";
-    sha256 = "1idaksw1vacmm83krxh5zlb12kad3dkz9ixh70glw1gaibib7vhm";
+  src = fetchFromGitHub {
+    owner = "arnholm";
+    repo = "codeblocks_sfmirror";
+    rev = "ce0132e755554a7563d79bdb6f8719b8b9422df6";
+    hash = "sha256-FoFCIvChvgIwAvjw8dw0ny30sdLMGwVtKXHCW/Z4Fwg=";
   };
 
-  nativeBuildInputs = [ pkg-config file zip wrapGAppsHook ];
-  buildInputs = [ wxGTK31 gtk3 ]
-    ++ lib.optionals contribPlugins [ hunspell gamin boost ];
-  enableParallelBuilding = true;
   patches = [
     ./writable-projects.patch
-    ./fix-clipboard-flush.patch
-    # Fix build on non-x86 machines
-    (fetchpatch {
-      name = "remove-int3.patch";
-      url = "https://github.com/arnholm/codeblocks_sfmirror/commit/d76c015c456561d2c7987935a5f4dc6c0932b0c4.patch";
-      sha256 = "sha256-dpH33vGf2aNdYTeLwxglYDNbvwoY2bGSG6YFRyoGw+A=";
-    })
-    (fetchpatch {
-      name = "remove-pragmas.patch";
-      url = "https://github.com/arnholm/codeblocks_sfmirror/commit/966949d5ab7f3cb86e2a2c7ef4e853ee209b5a1a.patch";
-      sha256 = "sha256-XjejjGOvDk3gl1/n9R69XATGLj5n7tOZNyG8vIlwfyg=";
-    })
-    # Fix build with GCC 11
-    (fetchpatch {
-      name = "use-gcc11-openfilelist.patch";
-      url = "https://github.com/arnholm/codeblocks_sfmirror/commit/a5ea6ff7ff301d739d3dc8145db1578f504ee4ca.patch";
-      sha256 = "sha256-kATaLej8kJf4xm0VicHfRetOepX8O9gOhwdna0qylvQ=";
-    })
-    (fetchpatch {
-      name = "use-gcc11-ccmanager.patch";
-      url = "https://github.com/arnholm/codeblocks_sfmirror/commit/04b7c50fb8c6a29b2d84579ee448d2498414d855.patch";
-      sha256 = "sha256-VPy/M6IvNBxUE4hZRbLExFm0DJf4gmertrqrvsXQNz4=";
-    })
-    # Fix build with wxGTK 3.1.5
-    (fetchpatch {
-      name = "use-wxgtk315.patch";
-      url = "https://github.com/arnholm/codeblocks_sfmirror/commit/2345b020b862ec855038dd32a51ebb072647f28d.patch";
-      sha256 = "sha256-RRjwZA37RllnG8cJdBEnASpEd8z0+ru96fjntO42OvU=";
-    })
-    (fetchpatch {
-      name = "fix-getstring.patch";
-      url = "https://github.com/arnholm/codeblocks_sfmirror/commit/dbdf5c5ea9e3161233f0588a7616b7e4fedc7870.patch";
-      sha256 = "sha256-DrEMFluN8vs0LERa7ULGshl7HdejpsuvXAMjIr/K1fQ=";
-    })
   ];
-  preConfigure = "substituteInPlace ./configure --replace /usr/bin/file ${file}/bin/file";
-  postConfigure = lib.optionalString stdenv.isLinux "substituteInPlace libtool --replace ldconfig ${stdenv.cc.libc.bin}/bin/ldconfig";
-  configureFlags = [ "--enable-pch=no" ] ++ lib.optionals contribPlugins [
-    ("--with-contrib-plugins" + lib.optionalString stdenv.isDarwin "=all,-FileManager,-NassiShneiderman")
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    file
+    libtool
+    pkg-config
+    wrapGAppsHook
+    zip
+  ];
+
+  buildInputs = [
+    gtk3
+    wxGTK32
+  ] ++ lib.optionals contribPlugins [
+    boost
+    gamin
+    hunspell
+  ];
+
+  preConfigure = ''
+    ./bootstrap
+  '';
+
+  postConfigure = lib.optionalString stdenv.isLinux ''
+    substituteInPlace libtool --replace ldconfig ${stdenv.cc.libc.bin}/bin/ldconfig
+  '';
+
+  configureFlags = [
+    "--enable-pch=no"
+  ] ++ lib.optionals contribPlugins [
+    ("--with-contrib-plugins" + lib.optionalString stdenv.isDarwin "=all,-FileManager")
     "--with-boost-libdir=${boost}/lib"
   ];
+
+  enableParallelBuilding = true;
+
   postInstall = lib.optionalString stdenv.isDarwin ''
     ln -s $out/lib/codeblocks/plugins $out/share/codeblocks/plugins
   '';
 
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
   meta = with lib; {
-    maintainers = [ maintainers.linquize ];
+    maintainers = with maintainers; [ linquize wegank ];
     platforms = platforms.all;
     description = "The open source, cross platform, free C, C++ and Fortran IDE";
-    longDescription =
-      ''
-        Code::Blocks is a free C, C++ and Fortran IDE built to meet the most demanding needs of its users.
-        It is designed to be very extensible and fully configurable.
-        Finally, an IDE with all the features you need, having a consistent look, feel and operation across platforms.
-      '';
+    longDescription = ''
+      Code::Blocks is a free C, C++ and Fortran IDE built to meet the most demanding needs of its users.
+      It is designed to be very extensible and fully configurable.
+      Finally, an IDE with all the features you need, having a consistent look, feel and operation across platforms.
+    '';
     homepage = "http://www.codeblocks.org";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
   };
 }
diff --git a/pkgs/applications/editors/codeblocks/fix-clipboard-flush.patch b/pkgs/applications/editors/codeblocks/fix-clipboard-flush.patch
deleted file mode 100644
index ee4ebd61af0b..000000000000
--- a/pkgs/applications/editors/codeblocks/fix-clipboard-flush.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/src/src/app.cpp b/src/src/app.cpp
-index 81130fd..f98d37b 100644
---- a/src/src/app.cpp
-+++ b/src/src/app.cpp
-@@ -602,7 +602,8 @@ bool CodeBlocksApp::OnInit()
-     m_BatchWindowAutoClose = true;
-     m_pSingleInstance      = nullptr;
- 
--    wxTheClipboard->Flush();
-+    if (wxTheClipboard->IsOpened())
-+        wxTheClipboard->Flush();
- 
-     wxCmdLineParser& parser = *Manager::GetCmdLineParser();
-     parser.SetDesc(cmdLineDesc);
-@@ -851,7 +852,8 @@ bool CodeBlocksApp::OnInit()
- 
- int CodeBlocksApp::OnExit()
- {
--    wxTheClipboard->Flush();
-+    if (wxTheClipboard->IsOpened())
-+        wxTheClipboard->Flush();
- 
-     if (g_DDEServer) delete g_DDEServer;
- 
