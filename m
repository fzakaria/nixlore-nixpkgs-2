From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-next: add meta.maintainers correctly
Date: Thu, 17 Aug 2023 01:10:18 +0000
Message-ID: <249658.patch.a7a20d0109c5@nixpkgs.nixlore.dev>
In-Reply-To: <249658@nixpkgs.nixlore.dev>
References: <249658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249658/commits/a7a20d0109c597dde914a42a3c64ce770458c9df
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old way of setting meta.maintainers removes other meta attributes
such as meta.mainProgram.
---
 pkgs/applications/window-managers/picom/picom-next.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/picom/picom-next.nix b/pkgs/applications/window-managers/picom/picom-next.nix
index e26519b034ef..22c748088074 100644
--- a/pkgs/applications/window-managers/picom/picom-next.nix
+++ b/pkgs/applications/window-managers/picom/picom-next.nix
@@ -29,5 +29,7 @@ picom.overrideAttrs (oldAttrs: {
     hash = "sha256-Mzf0533roLSODjMCPKyGSMbP7lIbT+PoLTZfoIBAI6g=";
   };
 
-  meta.maintainers = with lib.maintainers; oldAttrs.meta.maintainers ++ [ GKasparov ];
+  meta = oldAttrs.meta // {
+    maintainers = with lib.maintainers; oldAttrs.meta.maintainers ++ [ GKasparov ];
+  };
 })
