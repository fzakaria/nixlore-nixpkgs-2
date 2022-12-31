From: "Ming Di Leom" <43627182+curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/i2pd: add address4 and address6 options
Date: Sat, 31 Dec 2022 04:17:22 +0000
Message-ID: <208451.patch.b0049b8321b1@nixpkgs.nixlore.dev>
In-Reply-To: <208451@nixpkgs.nixlore.dev>
References: <208451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208451/commits/b0049b8321b15ef6010e4ac8d1ba073674a43cb4
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New configurations added in v2.38.0
---
 nixos/modules/services/networking/i2pd.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index eb38635baac2..8abcc5df8b52 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -114,6 +114,8 @@ let
       ++ (optionalNullString "ifname" cfg.ifname)
       ++ (optionalNullString "ifname4" cfg.ifname4)
       ++ (optionalNullString "ifname6" cfg.ifname6)
+      ++ (optionalNullString "address4" cfg.address4)
+      ++ (optionalNullString "address6" cfg.address6)
       ++ [
       (sec "limits")
       (intOpt "transittunnels" cfg.limits.transittunnels)
@@ -287,6 +289,22 @@ in
         '';
       };
 
+      address4 = mkOption {
+        type = with types; nullOr str;
+        default = null;
+        description = lib.mdDoc ''
+          Local IPv4 address to bind transport sockets to.
+        '';
+      };
+
+      address6 = mkOption {
+        type = with types; nullOr str;
+        default = null;
+        description = lib.mdDoc ''
+          Local IPv6 address to bind transport sockets to.
+        '';
+      };
+
       family = mkOption {
         type = with types; nullOr str;
         default = null;
