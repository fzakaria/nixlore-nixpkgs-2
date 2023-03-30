From: "Ryan Swart" <ryan@talosystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] multicharge: fix pkg-config
Date: Thu, 30 Mar 2023 08:07:33 +0000
Message-ID: <223883.patch.f1937c174924@nixpkgs.nixlore.dev>
In-Reply-To: <223883@nixpkgs.nixlore.dev>
References: <223883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223883/commits/f1937c174924a37b076cf9894d276cbb59ee41c6
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/chemistry/multicharge/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/chemistry/multicharge/default.nix b/pkgs/development/libraries/science/chemistry/multicharge/default.nix
index 5a5046cd2a54..f61f11225f1b 100644
--- a/pkgs/development/libraries/science/chemistry/multicharge/default.nix
+++ b/pkgs/development/libraries/science/chemistry/multicharge/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     substituteInPlace $out/lib/pkgconfig/${pname}.pc \
-      --replace "''${prefix}" ""
+      --replace "''${prefix}/" ""
   '';
 
   doCheck = true;
