From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! pkgs/top-level: pass system to the pure entrypoint
Date: Tue, 28 Mar 2023 10:16:35 +0000
Message-ID: <223545.patch.8837a23afbe0@nixpkgs.nixlore.dev>
In-Reply-To: <223545@nixpkgs.nixlore.dev>
References: <223545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223545/commits/8837a23afbe0d0d6997a3d154cf639bcd0757c91
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index ef72b30299f4..bc4fe7989e5a 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -52,7 +52,7 @@
 } @ args:
 
 # Check that either system or localSystem was passed
-assert localSystem.system != null;
+assert ((localSystem.system or null) != null || !localSystem ? device);
 
 let
   # Rename the function arguments
