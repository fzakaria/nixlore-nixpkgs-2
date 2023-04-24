From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: avoid -p flag for strip on aarch64-darwin
Date: Mon, 24 Apr 2023 07:33:41 +0000
Message-ID: <227919.patch.91bc06b6d723@nixpkgs.nixlore.dev>
In-Reply-To: <227919@nixpkgs.nixlore.dev>
References: <227919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227919/commits/91bc06b6d723031e561ace3f622f97ad78e51ac7
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 69a128382ff8..ffe99da86922 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -63,7 +63,6 @@ rec {
     unset SDKROOT
 
     stripAllFlags=" " # the Darwin "strip" command doesn't know "-s"
-  '' + lib.optionalString localSystem.isx86_64 ''
     stripDebugFlags="-S" # the Darwin "strip" command does something odd with "-p"
   '';
 
