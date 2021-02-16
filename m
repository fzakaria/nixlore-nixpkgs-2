From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] nixos/sourcehut: use toPythonApplication in systemPackages
Date: Tue, 16 Feb 2021 00:38:40 +0000
Message-ID: <113244.patch.3a25e31fd185@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/3a25e31fd18544d7dbbaf6e883e85a7bc8f53a30
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 7b35153936de..235d01bcd15a 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -137,7 +137,7 @@ in
         )
         cfg.settings);
 
-    environment.systemPackages = [ cfg.python ];
+    environment.systemPackages = with pkgs.sourcehut.python.pkgs; map toPythonApplication [ srht ];
 
     # PostgreSQL server
     services.postgresql.enable = mkOverride 999 true;
