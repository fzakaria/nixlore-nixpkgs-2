From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dockerTools.examples: don't use /dev/stdout as a file
Date: Thu, 04 May 2023 11:20:07 +0000
Message-ID: <229880.patch.6c6274969008@nixpkgs.nixlore.dev>
In-Reply-To: <229880@nixpkgs.nixlore.dev>
References: <229880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229880/commits/6c627496900869b0c1c879608cb613e3990ce94b
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/examples.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 5784e650dc2e..029c1a0fa099 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -65,11 +65,11 @@ rec {
     nginxConf = pkgs.writeText "nginx.conf" ''
       user nobody nobody;
       daemon off;
-      error_log /dev/stdout info;
+      error_log stderr info;
       pid /dev/null;
       events {}
       http {
-        access_log /dev/stdout;
+        access_log off;
         server {
           listen ${nginxPort};
           index index.html;
