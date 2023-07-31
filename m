From: "Casey Ransom" <cransom@hubns.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fireqos: add state directory
Date: Mon, 31 Jul 2023 20:20:10 +0000
Message-ID: <246417.patch.0452a484cf52@nixpkgs.nixlore.dev>
In-Reply-To: <246417@nixpkgs.nixlore.dev>
References: <246417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246417/commits/0452a484cf52bb41f8f4bfb8817201c162349df5
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the state directory (/var/run/fireqos) exists when ran, it allows
other tools like netdata to auto-detect and report QoS metrics.
---
 nixos/modules/services/networking/fireqos.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/fireqos.nix b/nixos/modules/services/networking/fireqos.nix
index b7f51a89c0e1..6331461abd93 100644
--- a/nixos/modules/services/networking/fireqos.nix
+++ b/nixos/modules/services/networking/fireqos.nix
@@ -35,6 +35,11 @@ in {
   };
 
   config = mkIf cfg.enable {
+
+    systemd.tmpfiles.rules = [
+      "d /run/fireqos 0755 root root -"
+    ];
+
     systemd.services.fireqos = {
       description = "FireQOS";
       after = [ "network.target" ];
