From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kea: Add the networkd prefix-delegation test to passthru
Date: Sun, 09 Oct 2022 22:44:46 +0000
Message-ID: <195295.patch.c915c462d88e@nixpkgs.nixlore.dev>
In-Reply-To: <195295@nixpkgs.nixlore.dev>
References: <195295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195295/commits/c915c462d88e17547af1bdcb8595a4cf89e5e88c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/kea/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/kea/default.nix b/pkgs/tools/networking/kea/default.nix
index f08c1eb1e848..88a0d0a180f0 100644
--- a/pkgs/tools/networking/kea/default.nix
+++ b/pkgs/tools/networking/kea/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   passthru.tests = {
-    inherit (nixosTests) kea;
+    inherit (nixosTests) kea systemd-networkd-ipv6-prefix-delegation;
   };
 
   meta = with lib; {
