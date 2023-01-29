From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] electron_19: mark insecure
Date: Sun, 29 Jan 2023 12:12:43 +0000
Message-ID: <213352.patch.37dab4a195ca@nixpkgs.nixlore.dev>
In-Reply-To: <213352@nixpkgs.nixlore.dev>
References: <213352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213352/commits/37dab4a195ca77121ff5571e8814ddfe7c0df80f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its support ended on November 30, 2022.

(cherry picked from commit 55046981cc33a2f9a72e421ab3f2e3cfbd27bc14)
---
 pkgs/development/tools/electron/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/generic.nix b/pkgs/development/tools/electron/generic.nix
index 76f2bc427590..eee953862890 100644
--- a/pkgs/development/tools/electron/generic.nix
+++ b/pkgs/development/tools/electron/generic.nix
@@ -32,7 +32,7 @@ let
       ++ optionals (versionAtLeast version "11.0.0") [ "aarch64-darwin" ]
       ++ optionals (versionOlder version "19.0.0") [ "i686-linux" ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    knownVulnerabilities = optional (versionOlder version "18.0.0") "Electron version ${version} is EOL";
+    knownVulnerabilities = optional (versionOlder version "20.0.0") "Electron version ${version} is EOL";
   };
 
   fetcher = vers: tag: hash: fetchurl {
