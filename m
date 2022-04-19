From: "Eric Corson" <emccorson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tools: add copySystemConfiguration to configuration file template
Date: Tue, 19 Apr 2022 10:12:08 +0000
Message-ID: <169303.patch.0edfd89d6e24@nixpkgs.nixlore.dev>
In-Reply-To: <169303@nixpkgs.nixlore.dev>
References: <169303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169303/commits/0edfd89d6e24064d2b0fd0853b8e19c42906dc1b
X-GitHub-Login: emccorson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/tools.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 2e088b977710..bf5ec0f9690b 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -206,6 +206,11 @@ in
         # Or disable the firewall altogether.
         # networking.firewall.enable = false;
 
+        # Copy the NixOS configuration file and link it from the resulting system
+        # (/run/current-system/configuration.nix). This is useful in case you
+        # accidentally delete configuration.nix.
+        # system.copySystemConfiguration = true;
+
         # This value determines the NixOS release from which the default
         # settings for stateful data, like file locations and database versions
         # on your system were taken. It‘s perfectly fine and recommended to leave
