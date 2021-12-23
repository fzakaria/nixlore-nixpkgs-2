From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] holochain-go: remove unmaintained version
Date: Thu, 23 Dec 2021 22:08:13 +0000
Message-ID: <151917.patch.a4c94c3861e3@nixpkgs.nixlore.dev>
In-Reply-To: <151917@nixpkgs.nixlore.dev>
References: <151917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151917/commits/a4c94c3861e364e4780ded2e96af1126b42c8bdd
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/holochain-go/default.nix | 29 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/servers/holochain-go/default.nix

diff --git a/pkgs/servers/holochain-go/default.nix b/pkgs/servers/holochain-go/default.nix
deleted file mode 100644
index f98352c5c95d..000000000000
--- a/pkgs/servers/holochain-go/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
-
-buildGoPackage rec {
-  pname = "holochain-go";
-  version = "0.1.0-alpha";
-  rev = "a17510b910a7a377441c152b8dccdbae1999f63f";
-
-  goPackagePath = "github.com/holochain/holochain-proto";
-
-
-  src = fetchFromGitHub {
-    inherit rev;
-    owner = "holochain";
-    repo = "holochain-proto";
-    sha256 = "19l29jnr63ximmyn4i4llv2mdwh306c2mpzmx2anj9z12wjpach0";
-  };
-
-  goDeps = ./deps.nix;
-
-  meta = {
-    description = "core implementation of validating DHT dApps in go";
-    longDescription = "Holographic storage for distributed applications -- a validating monotonic DHT backed by authoritative hashchains for data provenance";
-    homepage = "https://holochain.org/";
-    downloadPage = "https://developer.holochain.org/";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ gavin ];
-
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dab34668b217..fa66083e8439 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -361,6 +361,7 @@ mapAliases ({
   hepmc = hepmc2; # added 2019-08-05
   hexen = throw "hexen (SDL port) has been removed: abandoned by upstream."; # added 2019-12-11
   hicolor_icon_theme = hicolor-icon-theme; # added 2018-02-25
+  holochain-go = throw "holochain-go was abandoned by upstream"; # added 2022-01-01
   ht-rust = xh; # added 2021-02-13
   htmlTidy = html-tidy;  # added 2014-12-06
   hydra-flakes = throw "hydra-flakes: Flakes support has been merged into Hydra's master. Please use `hydra-unstable` now."; # added 2020-04-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d03597255424..65c63e0feee0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6387,8 +6387,6 @@ with pkgs;
 
   hockeypuck-web = callPackage ../servers/hockeypuck/web.nix { };
 
-  holochain-go = callPackage ../servers/holochain-go { };
-
   homesick = callPackage ../tools/misc/homesick { };
 
   honcho = callPackage ../tools/system/honcho { };
