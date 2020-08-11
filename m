From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/kresd: remove derivation from systemd.tmpfiles
Date: Tue, 11 Aug 2020 22:38:53 +0000
Message-ID: <95222.patch.ed89d043dc86@nixpkgs.nixlore.dev>
In-Reply-To: <95222@nixpkgs.nixlore.dev>
References: <95222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95222/commits/ed89d043dc86dc76b6f6df02f8db1153f8719b54
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using per-unit directives as per https://github.com/NixOS/nixpkgs/pull/95222#issuecomment-674512571
---
 nixos/modules/services/networking/kresd.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index 26ddd4e811ed..17c229581fba 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -134,8 +134,6 @@ in {
       CacheDirectoryMode = "0750";
     };
 
-    systemd.tmpfiles.packages = [ package ];
-
     # Try cleaning up the previously default location of cache file.
     # Note that /var/cache/* should always be safe to remove.
     # TODO: remove later, probably between 20.09 and 21.03
