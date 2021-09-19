From: "Erin Shepherd" <erin.shepherd@e43.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: mount /etc in the sandbox
Date: Sun, 19 Sep 2021 19:19:12 +0000
Message-ID: <138562.patch.fd928ba1214b@nixpkgs.nixlore.dev>
In-Reply-To: <138562@nixpkgs.nixlore.dev>
References: <138562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138562/commits/fd928ba1214b076cbef663c03974e4683f49b6e0
X-GitHub-Login: erincandescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last.fm integration is currently broken because /etc is absent.
This causes two problems:

 * Absence of /etc/resolv.conf results in DNS lookups failing
 * Absence of the CA certificate store means that even after this
   lookups continue to fail

Mounting /etc readonly in the sandbox fixes both of these
---
 nixos/modules/services/audio/navidrome.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index c2fe429f9844..e8ccdd8507c5 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -46,6 +46,7 @@ in {
         ReadWritePaths = "";
         BindReadOnlyPaths = [
           builtins.storeDir
+          "/etc"
         ] ++ lib.optional (cfg.settings ? MusicFolder) cfg.settings.MusicFolder;
         CapabilityBoundingSet = "";
         RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
