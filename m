From: "Ryan Swart" <ryan@talosystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mstore: fix pkg-config
Date: Thu, 30 Mar 2023 08:07:31 +0000
Message-ID: <223883.patch.15be8180f5d1@nixpkgs.nixlore.dev>
In-Reply-To: <223883@nixpkgs.nixlore.dev>
References: <223883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223883/commits/15be8180f5d1bac57771f39731e3f57d79665388
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/chemistry/mstore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/chemistry/mstore/default.nix b/pkgs/development/libraries/science/chemistry/mstore/default.nix
index 7fcdfbdf5492..86e03df16b0e 100644
--- a/pkgs/development/libraries/science/chemistry/mstore/default.nix
+++ b/pkgs/development/libraries/science/chemistry/mstore/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     substituteInPlace $out/lib/pkgconfig/${pname}.pc \
-      --replace "''${prefix}" ""
+      --replace "''${prefix}/" ""
   '';
 
   meta = with lib; {
