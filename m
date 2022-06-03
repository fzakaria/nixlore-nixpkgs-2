From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magnetico: remove
Date: Fri, 03 Jun 2022 09:21:08 +0000
Message-ID: <176080.patch.c32d5fa6c03d@nixpkgs.nixlore.dev>
In-Reply-To: <176080@nixpkgs.nixlore.dev>
References: <176080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176080/commits/c32d5fa6c03d065a2d810be3a653ad1e9ad4a8e8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

magnetico is archived by upstream.
---
 .../networking/p2p/magnetico/default.nix      | 32 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/magnetico/default.nix

diff --git a/pkgs/applications/networking/p2p/magnetico/default.nix b/pkgs/applications/networking/p2p/magnetico/default.nix
deleted file mode 100644
index 124e3492c8cd..000000000000
--- a/pkgs/applications/networking/p2p/magnetico/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, fetchFromGitHub, buildGoModule, go-bindata }:
-
-buildGoModule rec {
-  pname = "magnetico";
-  version = "0.12.0";
-
-  src = fetchFromGitHub {
-    owner  = "boramalper";
-    repo   = "magnetico";
-    rev    = "v${version}";
-    sha256 = "1avqnfn4llmc9xmpsjfc9ivki0cfvd8sljfzd9yac94xcj581s83";
-  };
-
-  vendorSha256 = "087kikj6sjhjxqymnj7bpxawfmwckihi6mbmi39w0bn2040aflx5";
-
-  nativeBuildInputs = [ go-bindata ];
-  buildPhase = ''
-    make magneticow magneticod
-  '';
-
-  checkPhase = ''
-    make test
-  '';
-
-  meta = with lib; {
-    description  = "Autonomous (self-hosted) BitTorrent DHT search engine suite";
-    homepage     = "https://github.com/boramalper/magnetico";
-    license      = licenses.agpl3;
-    badPlatforms = platforms.darwin;
-    maintainers  = with maintainers; [ rnhmjoj ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1e81ea80809e..28003dd9e217 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -823,6 +823,7 @@ mapAliases ({
   m3d-linux = throw "'m3d-linux' has been renamed to/replaced by 'm33-linux'"; # Converted to throw 2022-02-22
   mail-notification = throw "mail-notification has been removed from nixpkgs, as it's unmaintained and has dependencies on old gnome libraries we want to remove"; # Added 2021-08-21
   mailpile = throw "mailpile was removed from nixpkgs, as it is stuck on python2"; # Added 2022-01-12
+  magnetico = "magnetico is archived by upstream"; # Added 2022-06-03
   man_db = throw "'man_db' has been renamed to/replaced by 'man-db'"; # Converted to throw 2022-02-22
   manpages = throw "'manpages' has been renamed to/replaced by 'man-pages'"; # Converted to throw 2022-02-22
   marathon = throw "marathon has been removed from nixpkgs, as it's unmaintained"; # Added 2020-08-15
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 48cd2bea38ef..7498b05a2ad7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28017,8 +28017,6 @@ with pkgs;
     electron = electron_9;
   };
 
-  magnetico = callPackage ../applications/networking/p2p/magnetico { };
-
   mastodon-bot = nodePackages.mastodon-bot;
 
   matchbox = callPackage ../applications/window-managers/matchbox { };
