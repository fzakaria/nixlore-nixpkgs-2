From: "Tim Van Baak" <tim.vanbaak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/nebula: Update systemd service to be more like the source repo's
Date: Mon, 01 Feb 2021 02:49:17 +0000
Message-ID: <111518.patch.e3f113abc2ea@nixpkgs.nixlore.dev>
In-Reply-To: <111518@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518/commits/e3f113abc2ea4108ce1d39f5332d16341e773c83
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 6402262b59cb..b4ae91e19d07 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -171,7 +171,8 @@ in
           # Create systemd service for Nebula.
           "nebula@${netName}" = {
             description = "Nebula VPN service for ${netName}";
-            after = [ "network.target" ];
+            wants = [ "basic.target" ];
+            after = [ "basic.target" "network.target" ];
             before = [ "sshd.service" ];
             wantedBy = [ "multi-user.target" ];
             serviceConfig = mkMerge [
