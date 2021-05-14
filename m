From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/minecraft-server: fix build on i686
Date: Fri, 14 May 2021 23:20:22 +0000
Message-ID: <123049.patch.827f69cf0df7@nixpkgs.nixlore.dev>
In-Reply-To: <123049@nixpkgs.nixlore.dev>
References: <123049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123049/commits/827f69cf0df7104cb43d2488dc057a7a159b76e8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"at most 2047 MB RAM can be simulated"
---
 nixos/tests/minecraft-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/minecraft-server.nix b/nixos/tests/minecraft-server.nix
index e6e0bca972a9..dbe2cd6d56fe 100644
--- a/nixos/tests/minecraft-server.nix
+++ b/nixos/tests/minecraft-server.nix
@@ -24,7 +24,7 @@ in import ./make-test-python.nix ({ pkgs, ... }: {
       };
     };
 
-    virtualisation.memorySize = 2048;
+    virtualisation.memorySize = 2047;
   };
 
   testScript = ''
