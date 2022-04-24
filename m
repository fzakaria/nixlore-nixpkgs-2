From: "Congee" <congeec@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron: fix rpath for executable chrome_crashpad_handler
Date: Sun, 24 Apr 2022 08:44:50 +0000
Message-ID: <170066.patch.ae76fc45d889@nixpkgs.nixlore.dev>
In-Reply-To: <170066@nixpkgs.nixlore.dev>
References: <170066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170066/commits/ae76fc45d889e50c795e3384f326b0530d6b6c4c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chrome_crashpad_handler the crash reporter does not work if rpath is unpatched

(cherry picked from commit 97a94014f50ac4543c00bb00cfd4c6402e2f6269)
---
 pkgs/development/tools/electron/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/generic.nix b/pkgs/development/tools/electron/generic.nix
index 1a400fb25b7e..eb9752e8d348 100644
--- a/pkgs/development/tools/electron/generic.nix
+++ b/pkgs/development/tools/electron/generic.nix
@@ -90,7 +90,8 @@ let
       patchelf \
         --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
         --set-rpath "${atomEnv.libPath}:${electronLibPath}:$out/lib/electron" \
-        $out/lib/electron/electron
+        $out/lib/electron/electron \
+        ${lib.optionalString (! lib.versionOlder version "15.0.0") "$out/lib/electron/chrome_crashpad_handler" }
 
       wrapProgram $out/lib/electron/electron \
         --prefix LD_PRELOAD : ${lib.makeLibraryPath [ libXScrnSaver ]}/libXss.so.1 \
