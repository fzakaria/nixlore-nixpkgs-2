From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/radarr: fix type of argument in test script
Date: Mon, 06 Jun 2022 20:40:42 +0000
Message-ID: <176626.patch.c08942e1ad49@nixpkgs.nixlore.dev>
In-Reply-To: <176626@nixpkgs.nixlore.dev>
References: <176626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176626/commits/c08942e1ad495ec838965a886cb07c42b7e09f75
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/radarr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/radarr.nix b/nixos/tests/radarr.nix
index ed90025ac420..85fd6572f061 100644
--- a/nixos/tests/radarr.nix
+++ b/nixos/tests/radarr.nix
@@ -12,7 +12,7 @@ with lib;
 
   testScript = ''
     machine.wait_for_unit("radarr.service")
-    machine.wait_for_open_port("7878")
+    machine.wait_for_open_port(7878)
     machine.succeed("curl --fail http://localhost:7878/")
   '';
 })
