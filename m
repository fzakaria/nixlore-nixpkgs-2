From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/containers: add wants and after dependency for network interfaces
Date: Sun, 02 Jan 2022 17:51:00 +0000
Message-ID: <153234.patch.2efc9539a2cd@nixpkgs.nixlore.dev>
In-Reply-To: <153234@nixpkgs.nixlore.dev>
References: <153234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153234/commits/2efc9539a2cdebd95e30a8a2359df917a8d07fc5
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure network interfaces that should be moved into the container via
the --network-interface flag are available before starting the
container.
---
 nixos/modules/virtualisation/nixos-containers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 0838a57f0f37..711e99728d27 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -788,8 +788,8 @@ in
           if containerConfig.autoStart then
             {
               wantedBy = [ "machines.target" ];
-              wants = [ "network.target" ];
-              after = [ "network.target" ];
+              wants = [ "network.target" ] ++ (map (i: "sys-subsystem-net-devices-${i}.device") cfg.interfaces);
+              after = [ "network.target" ] ++ (map (i: "sys-subsystem-net-devices-${i}.device") cfg.interfaces);
               restartTriggers = [
                 containerConfig.path
                 config.environment.etc."containers/${name}.conf".source
