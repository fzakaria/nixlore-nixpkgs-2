From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gobetween: remove deleteVendor, enable checks
Date: Wed, 12 Aug 2020 10:19:08 +0000
Message-ID: <95247.patch.2e10c7a3f7cc@nixpkgs.nixlore.dev>
In-Reply-To: <95247@nixpkgs.nixlore.dev>
References: <95247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95247/commits/2e10c7a3f7ccbeea00c21632c25a13831defda46
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gobetween/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/servers/gobetween/default.nix b/pkgs/servers/gobetween/default.nix
index 97015f241914..9f28a89f51eb 100644
--- a/pkgs/servers/gobetween/default.nix
+++ b/pkgs/servers/gobetween/default.nix
@@ -11,8 +11,6 @@ buildGoModule rec {
     sha256 = "0bxf89l53sqan9qq23rwawjkcanv9p61sw56zjqhyx78f0bh0zbc";
   };
 
-  deleteVendor = true;
-
   patches = [
     ./gomod.patch
   ];
@@ -23,8 +21,6 @@ buildGoModule rec {
 
   vendorSha256 = "1nkni9ikpc0wngh5v0qmlpn5s9v85lb2ih22f3h3lih7nc29yv87";
 
-  doCheck = false;
-
   installPhase = ''
     mkdir -p $out/bin
     cp bin/gobetween $out/bin
