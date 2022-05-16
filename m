From: "Ian Kerins" <ianskerins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nitter: compile markdown
Date: Mon, 16 May 2022 01:16:18 +0000
Message-ID: <173214.patch.3ee582efd76e@nixpkgs.nixlore.dev>
In-Reply-To: <173214@nixpkgs.nixlore.dev>
References: <173214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173214/commits/3ee582efd76e9404cc7e7da7e19a3cea1cc6f1f1
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently compiles about.html, served at /about.

This step was added upstream in
8c2e0c66e271673a9dfe0bad22b523e4d2799049.
---
 pkgs/servers/nitter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
index a0115440b6ec..96547b87b362 100644
--- a/pkgs/servers/nitter/default.nix
+++ b/pkgs/servers/nitter/default.nix
@@ -29,6 +29,7 @@ nimPackages.buildNimPackage rec {
 
   postBuild = ''
     nim c --hint[Processing]:off -r tools/gencss
+    nim c --hint[Processing]:off -r tools/rendermd
   '';
 
   postInstall = ''
