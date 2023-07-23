From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/monado: link OpenXR runtimes
Date: Sun, 23 Jul 2023 09:44:16 +0000
Message-ID: <245005.patch.ce36e73fdba7@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005/commits/ce36e73fdba7264db7296fcac045e41601683a66
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/hardware/monado.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
index 3178c46c1a83..9933d905584f 100644
--- a/nixos/modules/services/hardware/monado.nix
+++ b/nixos/modules/services/hardware/monado.nix
@@ -69,6 +69,7 @@ in
     };
 
     environment.systemPackages = [ cfg.package ];
+    environment.pathsToLink = [ "/share/openxr" ];
   };
 
   meta.maintainers = with lib.maintainers; [ Scrumplex ];
