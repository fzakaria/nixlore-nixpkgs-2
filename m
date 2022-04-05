From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/tests/networking: test connectivity from both client & router
Date: Tue, 05 Apr 2022 10:51:47 +0000
Message-ID: <167327.patch.161dd27ee1ac@nixpkgs.nixlore.dev>
In-Reply-To: <167327@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327/commits/161dd27ee1ac84a78bda62a603dcb54ae1f8b15f
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index d49c7d943fd2..84693ee780c4 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -155,7 +155,7 @@ let
         client.succeed("ping -c 1 192.168.1.1")
         router.succeed("ping -c 1 192.168.1.1")
         router.succeed("ping -c 1 192.168.1.2")
-        router.succeed("ping -c 1 192.168.1.2")
+        client.succeed("ping -c 1 192.168.1.2")
       '';
     };
     dhcpSimple = {
