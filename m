From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal.buildCrystalPackage: ignore dwarf files
Date: Tue, 18 Apr 2023 21:17:07 +0000
Message-ID: <226931.patch.2041e40162bf@nixpkgs.nixlore.dev>
In-Reply-To: <226931@nixpkgs.nixlore.dev>
References: <226931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226931/commits/2041e40162bfaf932c5fef155bf18aaeb1c476b8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/build-package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index ee0646c25d18..dea386b875b4 100644
--- a/pkgs/development/compilers/crystal/build-package.nix
+++ b/pkgs/development/compilers/crystal/build-package.nix
@@ -150,6 +150,9 @@ stdenv.mkDerivation (mkDerivationArgs // {
 
   installCheckPhase = args.installCheckPhase or ''
     for f in $out/bin/*; do
+      if [ $f == $out/bin/*.dwarf ]; then
+        continue
+      fi
       $f --help > /dev/null
     done
   '';
