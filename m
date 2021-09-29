From: "Wei Tang" <wei@that.world>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarsnap: always ping ipv4 address in preStart
Date: Wed, 29 Sep 2021 01:11:32 +0000
Message-ID: <139823.patch.3158087c78c1@nixpkgs.nixlore.dev>
In-Reply-To: <139823@nixpkgs.nixlore.dev>
References: <139823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139823/commits/3158087c78c183651dffcce2ed56ff63e8348742
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/tarsnap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
index 8187042b4b80..3cf21c1baa7c 100644
--- a/nixos/modules/services/backup/tarsnap.nix
+++ b/nixos/modules/services/backup/tarsnap.nix
@@ -310,7 +310,7 @@ in
         # the service - therefore we sleep in a loop until we can ping the
         # endpoint.
         preStart = ''
-          while ! ping -q -c 1 v1-0-0-server.tarsnap.com &> /dev/null; do sleep 3; done
+          while ! ping -4 -q -c 1 v1-0-0-server.tarsnap.com &> /dev/null; do sleep 3; done
         '';
 
         script = let
