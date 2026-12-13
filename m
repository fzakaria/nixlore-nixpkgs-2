From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] erlang: enable strictDeps
Date: Sun, 13 Dec 2026 20:29:24 +0000
Message-ID: <602004.patch.61cfd1d0b19c@nixpkgs.nixlore.dev>
In-Reply-To: <602004@nixpkgs.nixlore.dev>
References: <602004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004/commits/61cfd1d0b19c2a7da5f2e8fd4914b41e55f6d0fb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/erlang/generic-builder.nix         | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index d320647360d1..acaff6a20f1c 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -20,6 +20,7 @@
   odbcSupport ? false,
   parallelBuild ? true,
 
+  bashNonInteractive,
   coreutils,
   fetchFromGitHub,
   gawk,
@@ -61,7 +62,6 @@ let
         libGLU
         wxwidgets_3_2
         libx11
-        wrapGAppsHook3
       ];
 
   major = builtins.head (builtins.splitVersion version);
@@ -95,15 +95,22 @@ stdenv.mkDerivation {
     LANG = "C.UTF-8";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     makeWrapper
     perl
     gnum4
     libxslt
     libxml2
-  ];
+  ]
+  # Wraps the programs with the GSettings and GTK paths of the wx GUI
+  ++ optionals (wxSupport && !stdenv.hostPlatform.isDarwin) [ wrapGAppsHook3 ]
+  # javac builds jinterface
+  ++ optionals javacSupport [ openjdk11 ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of erl, start and the other installed scripts
     ncurses
     openssl
     zlib
@@ -134,6 +141,8 @@ stdenv.mkDerivation {
   ++ optional javacSupport "--with-javac"
   ++ optional odbcSupport "--with-odbc=${unixodbc}"
   ++ optional wxSupport "--enable-wx"
+  # lib/wx/configure looks for wx-config on PATH and only warns when it is missing
+  ++ optional wxSupport "--with-wx-config=${lib.getExe' wxwidgets_3_2 "wx-config"}"
   ++ optional enableSystemd "--enable-systemd"
   ++ optional stdenv.hostPlatform.isDarwin "--enable-darwin-64bit";
 
