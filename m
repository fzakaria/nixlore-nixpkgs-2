From: "Ryan Swart" <ryan@talosystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dftd4: fix pkg-config
Date: Thu, 30 Mar 2023 08:07:29 +0000
Message-ID: <223883.patch.5c30108f5e98@nixpkgs.nixlore.dev>
In-Reply-To: <223883@nixpkgs.nixlore.dev>
References: <223883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223883/commits/5c30108f5e9857fb76098b9aa4f9ae7583321aa9
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/chemistry/dftd4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/chemistry/dftd4/default.nix b/pkgs/development/libraries/science/chemistry/dftd4/default.nix
index a099a14a8e63..c9f00fa72ee6 100644
--- a/pkgs/development/libraries/science/chemistry/dftd4/default.nix
+++ b/pkgs/development/libraries/science/chemistry/dftd4/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     substituteInPlace $out/lib/pkgconfig/${pname}.pc \
-      --replace "''${prefix}" ""
+      --replace "''${prefix}/" ""
   '';
 
   doCheck = true;
