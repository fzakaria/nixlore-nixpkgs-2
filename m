From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-whatsapp: build with go 1.20
Date: Sat, 18 Mar 2023 08:42:36 +0000
Message-ID: <221791.patch.78393d1dd735@nixpkgs.nixlore.dev>
In-Reply-To: <221791@nixpkgs.nixlore.dev>
References: <221791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221791/commits/78393d1dd7351513450623671d713a02d018311a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the build of github.com/yuin/goldmark/renderer breaks.

(cherry picked from commit c5c5ed93eb619a8e7b187dabd80fd86a4b5190ee)
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b667d5d85b2..36c679279713 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8643,7 +8643,9 @@ with pkgs;
 
   mautrix-telegram = recurseIntoAttrs (callPackage ../servers/mautrix-telegram { });
 
-  mautrix-whatsapp = callPackage ../servers/mautrix-whatsapp { };
+  mautrix-whatsapp = callPackage ../servers/mautrix-whatsapp {
+    buildGoModule = buildGo120Module;
+  };
 
   mcfly = callPackage ../tools/misc/mcfly { };
 
