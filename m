From: "William Carroll" <wpcarro@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/self-deploy: make systemd dependency conditional
Date: Thu, 03 Feb 2022 19:56:25 +0000
Message-ID: <158032.patch.036dbb8390fb@nixpkgs.nixlore.dev>
In-Reply-To: <158032@nixpkgs.nixlore.dev>
References: <158032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158032/commits/036dbb8390fb8d77add583519ee15b7b2f3a1f65
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As recommended in the discussion at #157883
---
 nixos/modules/services/system/self-deploy.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index 6224c8f748e9..d7130a13c731 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -126,9 +126,9 @@ in
 
   config = lib.mkIf cfg.enable {
     systemd.services.self-deploy = {
-      wantedBy = [ "multi-user.target" ];
+      inherit (cfg) startAt;
 
-      startAt = cfg.startAt;
+      wantedBy = [ "multi-user.target" ];
 
       requires = lib.mkIf (!(isPathType cfg.repository)) [ "network-online.target" ];
 
@@ -140,8 +140,7 @@ in
       path = with pkgs; [
         git
         nix
-        systemd
-      ];
+      ] ++ lib.optionals (cfg.switchCommand == "boot") [ systemd ];
 
       script = ''
         if [ ! -e ${repositoryDirectory} ]; then
