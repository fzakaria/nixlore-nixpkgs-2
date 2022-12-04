From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixVersions.nix_2_3: Remove
Date: Sun, 04 Dec 2022 00:07:33 +0000
Message-ID: <204371.patch.c9d3cdaf2eb0@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371/commits/c9d3cdaf2eb0f08ae05efefe0248747a80e402da
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.3 is the last version not using libarchive for decompression and
therefore prevents us from migrating the compression algorithm used for
the binary cache.
---
 .../doc/manual/release-notes/rl-2311.section.md |  2 ++
 pkgs/tools/package-management/nix/default.nix   | 17 +++--------------
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 69722b9ab53b..6263e6c5ec10 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -173,6 +173,8 @@
 
 - `nix-prefetch-git` now ignores global and user git config, to improve reproducibility.
 
+- `nixVersions.nix_2_3` has been removed, since it is the last version to not support compression agility using `libarchive`. Nix 2.4 or higher will be required to use the binary cache.
+
 - The [services.caddy.acmeCA](#opt-services.caddy.acmeCA) option now defaults to `null` instead of `"https://acme-v02.api.letsencrypt.org/directory"`, to use all of Caddy's default ACME CAs and enable Caddy's automatic issuer fallback feature by default, as recommended by upstream.
 
 - The default priorities of [`services.nextcloud.phpOptions`](#opt-services.nextcloud.phpOptions) have changed. This means that e.g.
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6a2b2948ff95..08ff913399be 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -14,9 +14,7 @@
 , confDir ? "/etc"
 }:
 let
-  boehmgc-nix_2_3 = boehmgc.override { enableLargeConfig = true; };
-
-  boehmgc-nix = boehmgc-nix_2_3.overrideAttrs (drv: {
+  boehmgc-nix = (boehmgc.override { enableLargeConfig = true; }).overrideAttrs (drv: {
     # Part of the GC solution in https://github.com/NixOS/nix/pull/4944
     patches = (drv.patches or [ ]) ++ [ ./patches/boehmgc-coroutine-sp-fallback.patch ];
   });
@@ -120,17 +118,6 @@ let
   };
 
 in lib.makeExtensible (self: ({
-  nix_2_3 = (common rec {
-    version = "2.3.16";
-    src = fetchurl {
-      url = "https://nixos.org/releases/nix/nix-${version}/nix-${version}.tar.xz";
-      hash = "sha256-fuaBtp8FtSVJLSAsO+3Nne4ZYLuBj2JpD2xEk7fCqrw=";
-    };
-    patches = [
-      patch-monitorfdhup
-    ];
-  }).override { boehmgc = boehmgc-nix_2_3; };
-
   nix_2_10 = common {
     version = "2.10.3";
     hash = "sha256-B9EyDUz/9tlcWwf24lwxCFmkxuPTVW7HFYvp0C4xGbc=";
@@ -217,6 +204,8 @@ in lib.makeExtensible (self: ({
 
   unstable = self.stable;
 } // lib.optionalAttrs config.allowAliases {
+  nix_2_3 = throw "nixVersions.nix_2_3 has been removed";
+
   nix_2_4 = throw "nixVersions.nix_2_4 has been removed";
 
   nix_2_5 = throw "nixVersions.nix_2_5 has been removed";
