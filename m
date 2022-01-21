From: "Solene Rapenne" <solene@perso.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusionInventory: add missing files
Date: Fri, 21 Jan 2022 22:18:52 +0000
Message-ID: <156102.patch.99e2a13da086@nixpkgs.nixlore.dev>
In-Reply-To: <156102@nixpkgs.nixlore.dev>
References: <156102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156102/commits/99e2a13da08680fd527076af16ea77c7c5a89938
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some .ids files normally found in the directory share within the package
were not included.

Help from upstream https://github.com/fusioninventory/fusioninventory-agent/issues/986

Fix https://github.com/NixOS/nixpkgs/issues/156100
---
 pkgs/servers/monitoring/fusion-inventory/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/monitoring/fusion-inventory/default.nix b/pkgs/servers/monitoring/fusion-inventory/default.nix
index c55c67f5f62d..c4e2cc53291b 100644
--- a/pkgs/servers/monitoring/fusion-inventory/default.nix
+++ b/pkgs/servers/monitoring/fusion-inventory/default.nix
@@ -63,6 +63,7 @@ perlPackages.buildPerlPackage rec {
 
     cp -r bin $out
     cp -r lib $out
+    cp -r share $out
 
     for cur in $out/bin/*; do
       if [ -x "$cur" ]; then
