From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebula: Add `restartTrigger` for config file
Date: Tue, 05 Sep 2023 18:48:30 +0000
Message-ID: <253491.patch.dae0e2227485@nixpkgs.nixlore.dev>
In-Reply-To: <253491@nixpkgs.nixlore.dev>
References: <253491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253491/commits/dae0e2227485d524a52a8e7cbf2b50334fe21021
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index e1a8c6740f57e..b76f8ca2e39a2 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -200,6 +200,10 @@ in
             after = [ "basic.target" "network.target" ];
             before = [ "sshd.service" ];
             wantedBy = [ "multi-user.target" ];
+            # Restart nebula when the config file changes.
+            # Without this, we may get "Current command vanished from the unit file"
+            # when the file changes and systemd will _not_ restart it.
+            restartTriggers = [ configFile ];
             serviceConfig = {
               Type = "simple";
               Restart = "always";
