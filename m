From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bind: Do not hardcode default zone access
Date: Sun, 01 Aug 2021 00:31:09 +0000
Message-ID: <132265.patch.1945ec5e7f3e@nixpkgs.nixlore.dev>
In-Reply-To: <132265@nixpkgs.nixlore.dev>
References: <132265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132265/commits/1945ec5e7f3e827cd1f8c3e2d308e58ad9fb04f1
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BIND doesn't support redefining values, so this line makes it impossible to create restricted zones.
---
 nixos/modules/services/networking/bind.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 480d5a184f25..69bc5eb78222 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -87,7 +87,6 @@ let
                      };
                    ''
                 }
-                allow-query { any; };
                 ${extraConfig}
               };
             '')
