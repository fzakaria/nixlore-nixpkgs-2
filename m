From: "Michael Raitza" <spacefrogg-git@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openafsServer: Remove dependency on syslog.target
Date: Sat, 11 Dec 2021 19:35:57 +0000
Message-ID: <150294.patch.c7c64b8316e2@nixpkgs.nixlore.dev>
In-Reply-To: <150294@nixpkgs.nixlore.dev>
References: <150294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150294/commits/c7c64b8316e22f879bdde594ef5793afd60701ef
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

syslog.target has been deprecated and removed
---
 nixos/modules/services/network-filesystems/openafs/server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
index c1bf83be77b9..9c974335defa 100644
--- a/nixos/modules/services/network-filesystems/openafs/server.nix
+++ b/nixos/modules/services/network-filesystems/openafs/server.nix
@@ -248,7 +248,7 @@ in {
     systemd.services = {
       openafs-server = {
         description = "OpenAFS server";
-        after = [ "syslog.target" "network.target" ];
+        after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
         restartIfChanged = false;
         unitConfig.ConditionPathExists = [
