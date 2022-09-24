From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] listmonk: fix frontend build using Webpack due to OpenSSL 3.0 deprecations
Date: Sat, 24 Sep 2022 15:38:46 +0000
Message-ID: <192782.patch.4392d9953b7b@nixpkgs.nixlore.dev>
In-Reply-To: <192782@nixpkgs.nixlore.dev>
References: <192782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192782/commits/4392d9953b7b4a6a1415383673f70b94aafea898
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the OpenSSL 3.0 section here https://medium.com/the-node-js-collection/node-js-17-is-here-8dba1e14e382 for explanations.
Adds the missing hooks (pre/postinstall).
---
 pkgs/servers/mail/listmonk/frontend.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/mail/listmonk/frontend.nix b/pkgs/servers/mail/listmonk/frontend.nix
index f1b8bf5c07e1..fd2632f4ce6d 100644
--- a/pkgs/servers/mail/listmonk/frontend.nix
+++ b/pkgs/servers/mail/listmonk/frontend.nix
@@ -18,11 +18,18 @@ yarn2nix-moretea.mkYarnPackage rec {
   yarnLock = ./yarn.lock;
   yarnNix = ./yarn.nix;
 
+  # For Node.js v17+, this is necessary.
+  NODE_OPTIONS = "--openssl-legacy-provider";
+
   installPhase = ''
+    run preInstall
+
     cd deps/listmonk-frontend/frontend
     npm run build
 
     mv dist $out
+
+    run postInstall
   '';
 
   doDist = false;
