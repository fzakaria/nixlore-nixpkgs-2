From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/squid: statically validate config using 'squid -k parse'
Date: Fri, 30 Jul 2021 10:51:06 +0000
Message-ID: <132058.patch.220de6361056@nixpkgs.nixlore.dev>
In-Reply-To: <132058@nixpkgs.nixlore.dev>
References: <132058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132058/commits/220de636105652b057a7386b6a46fd81d4997e01
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/squid.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/squid.nix b/nixos/modules/services/networking/squid.nix
index 9d063b92aa1e..12ff6324b62d 100644
--- a/nixos/modules/services/networking/squid.nix
+++ b/nixos/modules/services/networking/squid.nix
@@ -7,7 +7,7 @@ let
   cfg = config.services.squid;
 
 
-  squidConfig = pkgs.writeText "squid.conf"
+  squidConfigRaw = pkgs.writeText "squid.conf"
     (if cfg.configText != null then cfg.configText else
     ''
     #
@@ -95,6 +95,10 @@ let
     refresh_pattern .               0       20%     4320
   '');
 
+  squidConfig = pkgs.runCommand "squid-validated.conf" {} ''
+    ${pkgs.squid}/bin/squid -k parse -f "${squidConfigRaw}"
+    ln -s "${squidConfigRaw}" "$out"
+  '';
 in
 
 {
