From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] Updated to include additional format fixes to nordvpn package
Date: Fri, 30 Jul 2021 15:26:01 +0000
Message-ID: <132082.patch.169a073c226a@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/169a073c226ab73542caa3fcdb3a8da0617d792b
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nordvpn/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
index 328af97ba7e5..627674125f3d 100644
--- a/pkgs/tools/networking/nordvpn/default.nix
+++ b/pkgs/tools/networking/nordvpn/default.nix
@@ -13,9 +13,9 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [ libxml2 autoPatchelfHook dpkg ];
 
-  phases = [ "unpackPhase" "installPhase" "fixupPhase" "distPhase" ];
-
-  unpackPhase = "dpkg -x $src unpacked";
+  unpackPhase = ''
+    dpkg -x $src unpacked
+  '';
 
   installPhase = ''
     mkdir -p $out/
