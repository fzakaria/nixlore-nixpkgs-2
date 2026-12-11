From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopher64-netplay-server: drop
Date: Fri, 11 Dec 2026 02:44:16 +0000
Message-ID: <600597.patch.0d45148a2d68@nixpkgs.nixlore.dev>
In-Reply-To: <600597@nixpkgs.nixlore.dev>
References: <600597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600597/commits/0d45148a2d689954c56a053a1c85b4886d80e2a6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211024416.C6VNCbJxKYNGqWxxPiFlqhRZo5XPz_rlf9cGONTrRL4@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../go/gopher64-netplay-server/package.nix    | 29 -------------------
 pkgs/top-level/aliases.nix                    |  3 +-
 2 files changed, 2 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/go/gopher64-netplay-server/package.nix

diff --git a/pkgs/by-name/go/gopher64-netplay-server/package.nix b/pkgs/by-name/go/gopher64-netplay-server/package.nix
deleted file mode 100644
index 528f0bf3e6fb..000000000000
--- a/pkgs/by-name/go/gopher64-netplay-server/package.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "gopher64-netplay-server";
-  version = "1.0.39";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "gopher64";
-    repo = "gopher64-netplay-server";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-LlCM1MO6cK8rOAyt93zXOuSo/iGbNWNh3Wj01lmAhQk=";
-  };
-
-  vendorHash = "sha256-abXUtF92o73lKXJdsbrQsTEo18HUc3CP23wrgTXwN84=";
-
-  meta = {
-    description = "Dedicated netplay server for gopher64, simple64 and RMG";
-    homepage = "https://github.com/gopher64/gopher64-netplay-server";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "gopher64-netplay-server";
-    maintainers = with lib.maintainers; [ tomasajt ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7fc20748a09f..f755d8a282fc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1192,6 +1192,7 @@ mapAliases {
   goocanvas_1 = throw "'goocanvas_1' has been removed, as it relies on gtk2 libraries"; # Added 2026-08-11
   google-app-engine-go-sdk = throw "'google-app-engine-go-sdk' has been removed as it was replaced upstream and is now obsolete."; # Added 2026-10-22
   goose-lang = throw "'goose-lang' has been removed as it was archived upstream"; # Added 2026-11-12
+  gopher64-netplay-server = throw "'gopher64-netplay-server' has been removed as upstream deleted the repository after gopher64 moved to a new netplay implementation."; # Added 2026-12-10
   gosmore = throw "'gosmore' has been removed as it was unmaintained and relied on gtk2"; # Added 2026-07-26
   gphotos-sync = throw "'gphotos-sync' has been removed, as it was archived upstream due to API changes that ceased its functions"; # Added 2025-11-06
   gprbuild-boot = throw "'gprbuild-boot' has been renamed to/replaced by 'gnatPackages.gprbuild-boot'"; # Converted to throw 2025-10-27
@@ -2591,7 +2592,7 @@ mapAliases {
   silver-searcher = throw "'silver-searcher' has been removed as it has seen no development since 2020 and is stuck on the obsolete pcre library. Consider using 'silver-searcher-ng', which is a fork with support for PCRE2.";
   silverbullet-cli = lib.warnOnInstantiate "'silverbullet-cli' has been merged with 'silverbullet'. This package is now redundant." silverbullet; # Added 2026-10-28
   simple64 = throw "'simple64' has been removed as it is archived and unmaintained upstream. Consider using 'gopher64' or 'rmg' instead."; # Added 2026-10-31
-  simple64-netplay-server = gopher64-netplay-server; # Added 2026-08-01
+  simple64-netplay-server = throw "'simple64-netplay-server' has been removed as upstream deleted the repository after gopher64 moved to a new netplay implementation."; # Converted to throw 2026-12-10
   simple-mtpfs = throw "'simple-mtpfs has been removed because it is unmaintained upstream.'"; # Added 2026-07-30
   simpleBluez = warnAlias "'simpleBluez' has been renamed to 'simplebluez'" simplebluez; # Added 2026-02-18
   simpleDBus = warnAlias "'simpleDBus' has been renamed to 'simpledbus'" simpledbus; # Added 2026-02-12
