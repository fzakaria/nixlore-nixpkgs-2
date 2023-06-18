From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nextcloud*Packages: add description, homepage, licenses from JSON
Date: Sun, 18 Jun 2023 12:15:16 +0000
Message-ID: <238407.patch.c74490e00016@nixpkgs.nixlore.dev>
In-Reply-To: <238407@nixpkgs.nixlore.dev>
References: <238407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238407/commits/c74490e000168b59f73062a059608dce5a0e1859
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures this data is replicated in the meta attribute.
---
 pkgs/servers/nextcloud/packages/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
index e5874f2d94ac..3c0f28464cca 100644
--- a/pkgs/servers/nextcloud/packages/default.nix
+++ b/pkgs/servers/nextcloud/packages/default.nix
@@ -15,7 +15,7 @@ let packages = self:
     # This takes the data generated from the go tool.
     mkNextcloudDerivation = self.callPackage ({ }: { data }:
       pkgs.fetchNextcloudApp {
-        inherit (data) url sha256;
+        inherit (data) url sha256 description homepage licenses;
       }) {};
 
   } // lib.mapAttrs (type: pkgs: lib.makeExtensible (_: lib.mapAttrs (pname: data: self.mkNextcloudDerivation { inherit data; }) pkgs)) generatedJson;
