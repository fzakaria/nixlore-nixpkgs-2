From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenvBootstrapTools: use cctools-port
Date: Fri, 14 Jul 2023 18:53:43 +0000
Message-ID: <243527.patch.1ea66b4c85a6@nixpkgs.nixlore.dev>
In-Reply-To: <243527@nixpkgs.nixlore.dev>
References: <243527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243527/commits/1ea66b4c85a63c7b0a73ccfadf8de524c2965c2e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the Hydra build failure on staging-next. https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1635496356
---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 9c580447a6f4..bbdd12e3c047 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -26,7 +26,7 @@ in rec {
     singleBinary = false;
   });
 
-  cctools_ = darwin.cctools;
+  cctools_ = darwin.cctools-port;
 
   # Avoid debugging larger changes for now.
   bzip2_ = bzip2.override (args: { linkStatic = true; });
