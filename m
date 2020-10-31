From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: add tailscale to environment.systemPackages.
Date: Sat, 31 Oct 2020 01:04:03 +0000
Message-ID: <102201.patch.9a8d6011aacf@nixpkgs.nixlore.dev>
In-Reply-To: <102201@nixpkgs.nixlore.dev>
References: <102201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102201/commits/9a8d6011aacf22cb12b371978eb89ee5f49ae1f0
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use of Tailscale requires using the `tailscale` CLI to talk to the
daemon. If the CLI isn't in systemPackages, the resulting user experience
is confusing as the Tailscale daemon does nothing.

Signed-off-by: David Anderson <dave@natulte.net>
---
 nixos/modules/services/networking/tailscale.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 4d6aeb75ebd1..9a692f12b3d4 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -17,6 +17,7 @@ in {
   };
 
   config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.tailscale ]; # for the CLI
     systemd.services.tailscale = {
       description = "Tailscale client daemon";
 
