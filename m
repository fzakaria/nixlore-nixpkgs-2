From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: macosx metal support
Date: Tue, 15 Aug 2023 00:48:30 +0000
Message-ID: <249229.patch.ad0bbf0c1e53@nixpkgs.nixlore.dev>
In-Reply-To: <249229@nixpkgs.nixlore.dev>
References: <249229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249229/commits/ad0bbf0c1e5313af430ce2a74d9c480ff7d57618
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/drawterm/default.nix | 42 ++++++++++++++++++---------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
index 32421a62da59..78bd5813ea49 100644
--- a/pkgs/tools/admin/drawterm/default.nix
+++ b/pkgs/tools/admin/drawterm/default.nix
@@ -5,6 +5,7 @@
 , installShellFiles
 , makeWrapper
 , xorg
+, darwin
 , pkg-config
 , wayland-scanner
 , pipewire
@@ -15,16 +16,19 @@
 , pulseaudio
 , config
 }:
+let
+  plat = if stdenv.targetPlatform.isDarwin then "osx-cocoa" else config;
+in
 
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "unstable-2023-06-27";
+  version = "unstable-2023-08-14";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "36debf46ac184a22c6936345d22e4cfad995948c";
-    hash = "sha256-ebqw1jqeRC0FWeUIO/HaEovuwzU6+B48TjZbVJXByvA=";
+    rev = "0085f650ef3f481692b52c5389a3483421834998";
+    hash = "sha256-AiXyMc9M3dwcyaJe4dKe2ClOAAGH6DgZP7s8pNVrXU8=";
   };
 
   enableParallelBuilding = true;
@@ -32,15 +36,17 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ installShellFiles ] ++ {
     linux = [ pkg-config wayland-scanner ];
     unix = [ makeWrapper ];
-  }."${config}" or (throw "unsupported CONF");
+    osx-cocoa = [ makeWrapper ];
+  }."${plat}" or (throw "unsupported CONF");
 
   buildInputs = {
     linux = [ pipewire wayland wayland-protocols libxkbcommon wlr-protocols ];
-    unix = [ xorg.libX11 xorg.libXt ];
-  }."${config}" or (throw "unsupported CONF");
+    unix = with xorg; [ libX11 libXt ];
+    osx-cocoa = with darwin.apple_sdk.frameworks; [ Metal Cocoa QuartzCore ];
+  }."${plat}" or (throw "unsupported CONF");
 
-  # TODO: macos
-  makeFlags = [ "CONF=${config}" ];
+  makeFlags = [ "CONF=${plat}" ]
+    ++ lib.optional (plat == "osx-cocoa") "CC=clang";
 
   installPhase = {
     linux = ''
@@ -52,17 +58,27 @@ stdenv.mkDerivation {
       install -Dm755 -t $out/bin/ drawterm.bin
       makeWrapper ${pulseaudio}/bin/padsp $out/bin/drawterm --add-flags $out/bin/drawterm.bin
     '';
-  }."${config}" or (throw "unsupported CONF") + ''
+    osx-cocoa = ''
+      mkdir -p $out/{Applications,bin}
+      mv drawterm gui-cocoa/drawterm.app/
+      mv gui-cocoa/drawterm.app $out/Applications/
+      makeWrapper $out/Applications/drawterm.app/drawterm $out/bin/drawterm
+    '';
+  }."${plat}" or (throw "unsupported CONF") + ''
     installManPage drawterm.1
   '';
 
   passthru.updateScript = unstableGitUpdater { shallowClone = false; };
 
-  meta = with lib; {
+  meta = {
     description = "Connect to Plan 9 CPU servers from other operating systems.";
     homepage = "https://drawterm.9front.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ luc65r moody ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luc65r moody ];
+    # Use config instead of plat here so drawterm-wayland fails to build for darwin
+    platforms = with lib; {
+      unix = platforms.all;
+      linux = platforms.linux;
+    }."${config}" or (throw "unsupported CONF");
   };
 }
