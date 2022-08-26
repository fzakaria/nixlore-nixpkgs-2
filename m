From: "Daniel Siepmann" <coding@daniel-siepmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purple-signald: fix output path
Date: Fri, 26 Aug 2022 11:20:28 +0000
Message-ID: <188387.patch.d62730e1adaf@nixpkgs.nixlore.dev>
In-Reply-To: <188387@nixpkgs.nixlore.dev>
References: <188387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188387/commits/d62730e1adafdb3055c20b91853054a9163ca279
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin-plugins/purple-signald/default.nix                  | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix
index fd8342fbdead..50ae99ceaecf 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix
@@ -20,8 +20,7 @@ stdenv.mkDerivation rec {
 
   PKG_CONFIG_PURPLE_PLUGINDIR = "${placeholder "out"}/lib/purple-2";
   PKG_CONFIG_PURPLE_DATADIR = "${placeholder "out"}/share";
-
-  installFlags = [ "DESTDIR=$(out)" ];
+  PKG_CONFIG_PIDGIN_DATADIR = "${placeholder "out"}/share";
 
   meta = with lib; {
     homepage = "https://github.com/hoehermann/libpurple-signald";
