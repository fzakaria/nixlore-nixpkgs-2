From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv.mkDerivation: add checkInputs to buildInputs
Date: Wed, 23 Feb 2022 21:00:33 +0000
Message-ID: <161575.patch.a0c3a4b181fc@nixpkgs.nixlore.dev>
In-Reply-To: <161575@nixpkgs.nixlore.dev>
References: <161575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161575/commits/a0c3a4b181fc855d817acc6b241ebdd40074f263
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

today we only add them to nativeBuildInputs, but this is insufficient
when strictDeps is true.

also affects installCheckInputs.

Fixes #161570
---
 pkgs/stdenv/generic/make-derivation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 2465449867cb..bbf99020e23c 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -153,7 +153,9 @@ else let
     ]
     [
       (map (drv: drv.__spliced.hostHost or drv) depsHostHost)
-      (map (drv: drv.crossDrv or drv) buildInputs)
+      (map (drv: drv.crossDrv or drv) buildInputs
+         ++ lib.optionals doCheck' checkInputs
+         ++ lib.optionals doInstallCheck' installCheckInputs)
     ]
     [
       (map (drv: drv.__spliced.targetTarget or drv) depsTargetTarget)
