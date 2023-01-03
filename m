From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nitter: wait for online network
Date: Tue, 03 Jan 2023 20:15:13 +0000
Message-ID: <208924.patch.80d6a33ba604@nixpkgs.nixlore.dev>
In-Reply-To: <208924@nixpkgs.nixlore.dev>
References: <208924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208924/commits/80d6a33ba604c6aa421c775a1f903f0c0346e5fe
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nitter.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
index f0cb5cc15138..9e6ae189660d 100644
--- a/nixos/modules/services/misc/nitter.nix
+++ b/nixos/modules/services/misc/nitter.nix
@@ -306,7 +306,8 @@ in
     systemd.services.nitter = {
         description = "Nitter (An alternative Twitter front-end)";
         wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
         serviceConfig = {
           DynamicUser = true;
           StateDirectory = "nitter";
