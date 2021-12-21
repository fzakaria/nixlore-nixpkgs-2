From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: Allow read access to /etc
Date: Tue, 21 Dec 2021 21:33:42 +0000
Message-ID: <151642.patch.f993a0a27d26@nixpkgs.nixlore.dev>
In-Reply-To: <151642@nixpkgs.nixlore.dev>
References: <151642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151642/commits/f993a0a27d260feda4a98d9554ccdceb9117fe25
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows dns resolution in the server to work, fixing connections
to external web services on machines that don't run their own DNS
resolver.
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
