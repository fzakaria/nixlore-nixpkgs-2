From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: also link nixosTests.syncthing in passthru.tests
Date: Tue, 02 Aug 2022 12:53:24 +0000
Message-ID: <184819.patch.ad6ec5ede67b@nixpkgs.nixlore.dev>
In-Reply-To: <184819@nixpkgs.nixlore.dev>
References: <184819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184819/commits/ad6ec5ede67bba88b245a948abc53bd80de9574f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change it linked syncthing-init and syncthing-relay but was
missing the main syncthing test itself.

(cherry picked from commit b5900c1bb9d980935eb236c7209590c87715ee0e)
---
 pkgs/applications/networking/syncthing/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index f09f9fb45ab3..39e76da67bc4 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -34,9 +34,8 @@ let
 
       inherit postInstall;
 
-      passthru.tests = with nixosTests; {
-        init = syncthing-init;
-        relay = syncthing-relay;
+      passthru.tests = {
+        inherit (nixosTests) syncthing syncthing-init syncthing-relay;
       };
 
       meta = with lib; {
