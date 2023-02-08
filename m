From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] transmission: Clean up the expression
Date: Wed, 08 Feb 2023 14:21:22 +0000
Message-ID: <215316.patch.fb87bf2d59b1@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316/commits/fb87bf2d59b135661428fc245c9db434094e361c
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use one dependency per-line for cleaner diffs.
- Order derivation attributes according to convention.
- Extract apparmor rules expression into let binding.
- Use finalAttrs instead of let binding for consistent overriding.
---
 .../networking/p2p/transmission/default.nix   | 132 ++++++++++--------
 1 file changed, 77 insertions(+), 55 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index cc82c5038083..14127e552d91 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -32,17 +32,16 @@
 , apparmorRulesFromClosure
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
+  pname = "transmission";
   version = "3.00";
 
-in stdenv.mkDerivation {
-  pname = "transmission";
-  inherit version;
+  outputs = [ "out" "apparmor" ];
 
   src = fetchFromGitHub {
     owner = "transmission";
     repo = "transmission";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "0ccg0km54f700x9p0jsnncnwvfnxfnxf7kcm7pcx1cj0vw78924z";
     fetchSubmodules = true;
   };
@@ -55,28 +54,14 @@ in stdenv.mkDerivation {
     })
   ];
 
-  outputs = [ "out" "apparmor" ];
-
-  cmakeFlags =
-    let
-      mkFlag = opt: if opt then "ON" else "OFF";
-    in
-    [
-      "-DENABLE_MAC=OFF" # requires xcodebuild
-      "-DENABLE_GTK=${mkFlag enableGTK3}"
-      "-DENABLE_QT=${mkFlag enableQt}"
-      "-DENABLE_DAEMON=${mkFlag enableDaemon}"
-      "-DENABLE_CLI=${mkFlag enableCli}"
-      "-DINSTALL_LIB=${mkFlag installLib}"
-    ];
-
   nativeBuildInputs = [
     pkg-config
     cmake
-  ]
-  ++ lib.optionals enableGTK3 [ wrapGAppsHook ]
-  ++ lib.optionals enableQt [ qt5.wrapQtAppsHook ]
-  ;
+  ] ++ lib.optionals enableGTK3 [
+    wrapGAppsHook
+  ] ++ lib.optionals enableQt [
+    qt5.wrapQtAppsHook
+  ];
 
   buildInputs = [
     openssl
@@ -89,38 +74,76 @@ in stdenv.mkDerivation {
     miniupnpc
     dht
     libnatpmp
-  ]
-  ++ lib.optionals enableQt [ qt5.qttools qt5.qtbase ]
-  ++ lib.optionals enableGTK3 [ gtk3 xorg.libpthreadstubs ]
-  ++ lib.optionals enableSystemd [ systemd ]
-  ++ lib.optionals stdenv.isLinux [ inotify-tools ]
-  ++ lib.optionals stdenv.isDarwin [ libiconv ];
+  ] ++ lib.optionals enableQt [
+    qt5.qttools
+    qt5.qtbase
+  ] ++ lib.optionals enableGTK3 [
+    gtk3
+    xorg.libpthreadstubs
+  ] ++ lib.optionals enableSystemd [
+    systemd
+  ] ++ lib.optionals stdenv.isLinux [
+    inotify-tools
+  ] ++ lib.optionals stdenv.isDarwin [
+    libiconv
+  ];
+
+  cmakeFlags =
+    let
+      mkFlag = opt: if opt then "ON" else "OFF";
+    in
+    [
+      "-DENABLE_MAC=OFF" # requires xcodebuild
+      "-DENABLE_GTK=${mkFlag enableGTK3}"
+      "-DENABLE_QT=${mkFlag enableQt}"
+      "-DENABLE_DAEMON=${mkFlag enableDaemon}"
+      "-DENABLE_CLI=${mkFlag enableCli}"
+      "-DINSTALL_LIB=${mkFlag installLib}"
+    ];
 
-  postInstall = ''
-    mkdir $apparmor
-    cat >$apparmor/bin.transmission-daemon <<EOF
-    include <tunables/global>
-    $out/bin/transmission-daemon {
-      include <abstractions/base>
-      include <abstractions/nameservice>
-      include <abstractions/ssl_certs>
-      include "${apparmorRulesFromClosure { name = "transmission-daemon"; } ([
-        curl libevent openssl pcre zlib libnatpmp miniupnpc
-      ] ++ lib.optionals enableSystemd [ systemd ]
-        ++ lib.optionals stdenv.isLinux [ inotify-tools ]
-      )}"
-      r @{PROC}/sys/kernel/random/uuid,
-      r @{PROC}/sys/vm/overcommit_memory,
-      r @{PROC}/@{pid}/environ,
-      r @{PROC}/@{pid}/mounts,
-      rwk /tmp/tr_session_id_*,
+  postInstall =
+    let
+      rules =
+        apparmorRulesFromClosure
+          {
+            name = "transmission-daemon";
+          }
+          ([
+            curl
+            libevent
+            openssl
+            pcre
+            zlib
+            libnatpmp
+            miniupnpc
+          ] ++ lib.optionals enableSystemd [
+            systemd
+          ]
+          ++ lib.optionals stdenv.isLinux [
+            inotify-tools
+          ]);
+    in
+    ''
+      mkdir "$apparmor"
+      cat >"$apparmor/bin.transmission-daemon" <<EOF
+      include <tunables/global>
+      $out/bin/transmission-daemon {
+        include <abstractions/base>
+        include <abstractions/nameservice>
+        include <abstractions/ssl_certs>
+        include "${rules}"
+        r @{PROC}/sys/kernel/random/uuid,
+        r @{PROC}/sys/vm/overcommit_memory,
+        r @{PROC}/@{pid}/environ,
+        r @{PROC}/@{pid}/mounts,
+        rwk /tmp/tr_session_id_*,
 
-      r $out/share/transmission/web/**,
+        r $out/share/transmission/web/**,
 
-      include <local/bin.transmission-daemon>
-    }
-    EOF
-  '';
+        include <local/bin.transmission-daemon>
+      }
+      EOF
+    '';
 
   passthru.tests = {
     apparmor = nixosTests.transmission; # starts the service with apparmor enabled
@@ -145,5 +168,4 @@ in stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ astsmtl ];
     platforms = lib.platforms.unix;
   };
-
-}
+})
