From: "Ian Kerins" <ianskerins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/navidrome: bind /etc for ca-certificates
Date: Tue, 14 Jun 2022 04:07:33 +0000
Message-ID: <177600.patch.b0c503fd332d@nixpkgs.nixlore.dev>
In-Reply-To: <177600@nixpkgs.nixlore.dev>
References: <177600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177600/commits/b0c503fd332d495d2ba58c8eb10928871d4bafb0
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Navidrome needs to make outbound HTTP requests when using external
itegrations such as last.fm. Bind /etc to provide the root certificates
needed to do this.
---
 nixos/modules/services/audio/navidrome.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 3660e05310be..0f501e0c1d19 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -46,6 +46,7 @@ in {
         ReadWritePaths = "";
         BindReadOnlyPaths = [
           builtins.storeDir
+          "/etc" # for ca-certificates
         ] ++ lib.optional (cfg.settings ? MusicFolder) cfg.settings.MusicFolder;
         CapabilityBoundingSet = "";
         RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
