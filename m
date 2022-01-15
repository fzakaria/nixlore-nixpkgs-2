From: "Brandon Weeks" <me@brandonweeks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron: mark versions <= 12 as EOL
Date: Sat, 15 Jan 2022 11:31:38 +0000
Message-ID: <155096.patch.f9ebdb983d6d@nixpkgs.nixlore.dev>
In-Reply-To: <155096@nixpkgs.nixlore.dev>
References: <155096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155096/commits/f9ebdb983d6d432ec93384ab952b3b48bd34b20e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79e607c35195d45ea766450831b6f954099c30d5)
---
 pkgs/development/tools/electron/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/generic.nix b/pkgs/development/tools/electron/generic.nix
index cbbceba70248..f70767a05919 100644
--- a/pkgs/development/tools/electron/generic.nix
+++ b/pkgs/development/tools/electron/generic.nix
@@ -28,7 +28,7 @@ let
     maintainers = with maintainers; [ travisbhartwell manveru prusnak ];
     platforms = [ "x86_64-darwin" "x86_64-linux" "i686-linux" "armv7l-linux" "aarch64-linux" ]
       ++ optionals (versionAtLeast version "11.0.0") [ "aarch64-darwin" ];
-    knownVulnerabilities = optional (versionOlder version "12.0.0") "Electron version ${version} is EOL";
+    knownVulnerabilities = optional (versionOlder version "13.0.0") "Electron version ${version} is EOL";
   };
 
   fetcher = vers: tag: hash: fetchurl {
