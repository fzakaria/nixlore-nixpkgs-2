From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] Ran nixfmt and removed unnecessary comment
Date: Tue, 15 Jun 2021 20:03:23 +0000
Message-ID: <126987.patch.c10a3118b370@nixpkgs.nixlore.dev>
In-Reply-To: <126987@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987/commits/c10a3118b37078817aa17a1cb35650d671d11b1e
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/notify-updates.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/tasks/notify-updates.nix b/nixos/modules/tasks/notify-updates.nix
index 4a527601470e..da73d3749aa2 100644
--- a/nixos/modules/tasks/notify-updates.nix
+++ b/nixos/modules/tasks/notify-updates.nix
@@ -4,8 +4,7 @@ with lib;
 
 let cfg = config.system.notifyUpdates;
 
-in
-{
+in {
   options = {
     system.notifyUpdates = {
 
@@ -19,7 +18,6 @@ in
 
       channel = mkOption {
         type = types.str;
-        #default = null;
         example = "https://nixos.org/channels/nixos-unstable";
         description = ''
           The URI of the NixOS channel to use for checking updates.
@@ -44,11 +42,7 @@ in
         inherit (config.environment.sessionVariables) NIX_PATH;
       };
 
-      path = with pkgs; [
-        coreutils
-        curl
-        libnotify
-      ];
+      path = with pkgs; [ coreutils curl libnotify ];
 
       script = ''
         current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
