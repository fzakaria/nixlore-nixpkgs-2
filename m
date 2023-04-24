From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-daemon: set nixpkgs=${pkgs.path} when in pure eval mode
Date: Mon, 24 Apr 2023 02:08:35 +0000
Message-ID: <227910.patch.6a449e31f764@nixpkgs.nixlore.dev>
In-Reply-To: <227910@nixpkgs.nixlore.dev>
References: <227910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227910/commits/6a449e31f7645666f9e9a9dcc143595d4df8d62e
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index f37d197f1621..001d4745a04c 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -369,7 +369,10 @@ in
 
       nixPath = mkOption {
         type = types.listOf types.str;
-        default = [
+        default = if lib.inPureEvalMode then [
+          "nixpkgs=${toString pkgs.path}"
+        ]
+        else [
           "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos"
           "nixos-config=/etc/nixos/configuration.nix"
           "/nix/var/nix/profiles/per-user/root/channels"
