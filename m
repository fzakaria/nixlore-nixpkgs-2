From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nixos/tests/powerdns: fix for networkd?
Date: Wed, 23 Nov 2022 09:37:11 +0000
Message-ID: <202488.patch.36c52e1df55d@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488/commits/36c52e1df55d99bcbf053644cf370e80c8208429
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/powerdns-admin.nix | 2 ++
 nixos/tests/powerdns.nix       | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/nixos/tests/powerdns-admin.nix b/nixos/tests/powerdns-admin.nix
index 4d763c9c6f6e..8ebeda55aaa1 100644
--- a/nixos/tests/powerdns-admin.nix
+++ b/nixos/tests/powerdns-admin.nix
@@ -25,6 +25,8 @@ let
           secretKeyFile = "/etc/powerdns-admin/secret";
           saltFile = "/etc/powerdns-admin/salt";
         };
+        # Occupies port 53 otherwise
+        services.resolved.enable = false;
         # It's insecure to have secrets in the world-readable nix store, but this is just a test
         environment.etc."powerdns-admin/secret".text = "secret key";
         environment.etc."powerdns-admin/salt".text = "salt";
diff --git a/nixos/tests/powerdns.nix b/nixos/tests/powerdns.nix
index d3708d25f0fb..b85a2863a7b8 100644
--- a/nixos/tests/powerdns.nix
+++ b/nixos/tests/powerdns.nix
@@ -13,6 +13,9 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       zone-cache-refresh-interval=0
     '';
 
+    # Occupies port 53 otherwise
+    services.resolved.enable = false;
+
     services.mysql = {
       enable = true;
       package = pkgs.mariadb;
