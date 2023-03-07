From: "Kevin Robert Stravers" <macocio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: Wrap application for wayland
Date: Tue, 07 Mar 2023 11:56:34 +0000
Message-ID: <219974.patch.0941d1b56cab@nixpkgs.nixlore.dev>
In-Reply-To: <219974@nixpkgs.nixlore.dev>
References: <219974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219974/commits/0941d1b56cab47928d753c5683c7ea334903ef12
X-GitHub-Login: kstrafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise unable to enter the SSO login screen.
---
 .../networking/instant-messengers/webex/default.nix    | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
index a01df75371c8..861ec1893fce 100644
--- a/pkgs/applications/networking/instant-messengers/webex/default.nix
+++ b/pkgs/applications/networking/instant-messengers/webex/default.nix
@@ -141,11 +141,19 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  wrapper = ''
+    if [[ -v WAYLAND_DISPLAY ]]; then
+      export QT_QPA_PLATFORM=xcb
+      export QT_XCB_GL_INTEGRATION=none
+    fi
+    $out/opt/Webex/bin/CiscoCollabHost
+  '';
+
   installPhase = ''
     mkdir -p "$out/bin" "$out/share/applications"
     cp -r opt "$out"
 
-    ln -s "$out/opt/Webex/bin/CiscoCollabHost" "$out/bin/webex"
+    echo "${wrapper}" > "$out/bin/webex"
     chmod +x $out/bin/webex
 
     mv "$out/opt/Webex/bin/webex.desktop" "$out/share/applications/webex.desktop"
