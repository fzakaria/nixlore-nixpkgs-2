From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracker: Disable tests on 32bit platforms
Date: Sat, 29 Apr 2023 13:42:29 +0000
Message-ID: <228922.patch.52096820a481@nixpkgs.nixlore.dev>
In-Reply-To: <228922@nixpkgs.nixlore.dev>
References: <228922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228922/commits/52096820a4819391bf51816fabbeaf3b409599ac
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tracker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
index b933f8b97ad9..2da4a3a3ca78 100644
--- a/pkgs/development/libraries/tracker/default.nix
+++ b/pkgs/development/libraries/tracker/default.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     # https://gitlab.gnome.org/GNOME/tracker/-/issues/397
     !stdenv.isAarch64
     # https://gitlab.gnome.org/GNOME/tracker/-/issues/398
-    && !stdenv.isi686;
+    && !stdenv.is32bit;
 
   postPatch = ''
     chmod +x \
