From: "Danny Wensley" <danny@wensley.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/paperless: allow systemd units to access /tmp/paperless
Date: Wed, 20 Sep 2023 16:03:02 +0000
Message-ID: <256323.patch.0777099ae695@nixpkgs.nixlore.dev>
In-Reply-To: <256323@nixpkgs.nixlore.dev>
References: <256323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256323/commits/0777099ae6952350b4ebafbf00fe7bbb33644487
X-GitHub-Login: techninja1008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 74a3b49ac9a6..9b2d084a34ba 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -51,6 +51,7 @@ let
       cfg.consumptionDir
       cfg.dataDir
       cfg.mediaDir
+      "/tmp/paperless"
     ];
     CacheDirectory = "paperless";
     CapabilityBoundingSet = "";
@@ -320,7 +321,7 @@ in
         # Enable internet access
         PrivateNetwork = false;
         # Restrict write access
-        BindPaths = [];
+        BindPaths = [ ];
         BindReadOnlyPaths = [
           "/nix/store"
           "-/etc/resolv.conf"
