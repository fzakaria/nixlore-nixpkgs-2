From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/83] electron-cash: drop ignored doInstallCheck
Date: Sun, 13 Dec 2026 17:29:42 +0000
Message-ID: <601939.patch.db9377a6b954@nixpkgs.nixlore.dev>
In-Reply-To: <601939@nixpkgs.nixlore.dev>
References: <601939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601939/commits/db9377a6b9540f2babcbe7a264a473e1c65250a9
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I283c65688d2a9811e0af6e52e89c71276a6a6964
---
 pkgs/by-name/el/electron-cash/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/el/electron-cash/package.nix b/pkgs/by-name/el/electron-cash/package.nix
index 05bd7ee5157b..2a2c3a67bac0 100644
--- a/pkgs/by-name/el/electron-cash/package.nix
+++ b/pkgs/by-name/el/electron-cash/package.nix
@@ -89,7 +89,6 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
-  doInstallCheck = true;
   installCheckPhase = ''
     output="$($out/bin/electron-cash help 2>&1)"
     if [[ "$output" == *"failed to load"* ]]; then
