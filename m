From: "Ming Di Leom" <43627182+curbengh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/i2pd: remove deprecated ntcp options
Date: Sat, 31 Dec 2022 04:17:20 +0000
Message-ID: <208451.patch.397d36d1574b@nixpkgs.nixlore.dev>
In-Reply-To: <208451@nixpkgs.nixlore.dev>
References: <208451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208451/commits/397d36d1574beecfa8fdbee79d9a3f1fc7ab17fd
X-GitHub-Login: curbengh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntcp & ntcpproxy were deprecated in v2.38.0
limits.ntcpsoft, limits.ntcphard & limits.ntcpthreads were deprecated in v2.43.0
---
 nixos/modules/services/networking/i2pd.nix | 38 ----------------------
 1 file changed, 38 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 933ce4e432d0..c4660de4aca5 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -111,8 +111,6 @@ let
       ++ (optionalNullString "datadir" cfg.dataDir)
       ++ (optionalNullInt "share" cfg.share)
       ++ (optionalNullBool "ssu" cfg.ssu)
-      ++ (optionalNullBool "ntcp" cfg.ntcp)
-      ++ (optionalNullString "ntcpproxy" cfg.ntcpProxy)
       ++ (optionalNullString "ifname" cfg.ifname)
       ++ (optionalNullString "ifname4" cfg.ifname4)
       ++ (optionalNullString "ifname6" cfg.ifname6)
@@ -121,9 +119,6 @@ let
       (intOpt "transittunnels" cfg.limits.transittunnels)
       (intOpt "coresize" cfg.limits.coreSize)
       (intOpt "openfiles" cfg.limits.openFiles)
-      (intOpt "ntcphard" cfg.limits.ntcpHard)
-      (intOpt "ntcpsoft" cfg.limits.ntcpSoft)
-      (intOpt "ntcpthreads" cfg.limits.ntcpThreads)
       (sec "upnp")
       (boolOpt "enabled" cfg.upnp.enable)
       (sec "precomputation")
@@ -340,15 +335,6 @@ in
         '';
       };
 
-      ntcpProxy = mkOption {
-        type = with types; nullOr str;
-        default = null;
-        description = lib.mdDoc ''
-          Proxy URL for NTCP transport.
-        '';
-      };
-
-      ntcp = mkEnableTrueOption "ntcp";
       ssu = mkEnableOption (lib.mdDoc "SSU");
 
       ssu2.enable = mkEnableTrueOption "SSU2";
@@ -544,30 +530,6 @@ in
         '';
       };
 
-      limits.ntcpHard = mkOption {
-        type = types.int;
-        default = 0;
-        description = lib.mdDoc ''
-          Maximum number of active transit sessions.
-        '';
-      };
-
-      limits.ntcpSoft = mkOption {
-        type = types.int;
-        default = 0;
-        description = lib.mdDoc ''
-          Threshold to start probabalistic backoff with ntcp sessions (default: use system limit).
-        '';
-      };
-
-      limits.ntcpThreads = mkOption {
-        type = types.int;
-        default = 1;
-        description = lib.mdDoc ''
-          Maximum number of threads used by NTCP DH worker.
-        '';
-      };
-
       yggdrasil.enable = mkEnableOption (lib.mdDoc "Yggdrasil");
 
       yggdrasil.address = mkOption {
