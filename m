From: "Yannick Markus" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bookstack: fix update.sh script
Date: Wed, 30 Mar 2022 14:56:52 +0000
Message-ID: <166427.patch.96609d9502fe@nixpkgs.nixlore.dev>
In-Reply-To: <166427@nixpkgs.nixlore.dev>
References: <166427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166427/commits/96609d9502fe0c03afafacc5b43791791426860d
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/bookstack/update.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/bookstack/update.sh b/pkgs/servers/web-apps/bookstack/update.sh
index f61a51105902..6a6481bacc3a 100755
--- a/pkgs/servers/web-apps/bookstack/update.sh
+++ b/pkgs/servers/web-apps/bookstack/update.sh
@@ -7,7 +7,7 @@ if ! command -v composer2nix &> /dev/null; then
   exit 1
 fi
 
-CURRENT_VERSION=$(nix eval --raw '(with import ../../../.. {}; bookstack.version)')
+CURRENT_VERSION=$(nix eval -f ../../../.. --raw bookstack.version)
 TARGET_VERSION_REMOTE=$(curl https://api.github.com/repos/bookstackapp/bookstack/releases/latest | jq -r ".tag_name")
 TARGET_VERSION=${TARGET_VERSION_REMOTE:1}
 BOOKSTACK=https://github.com/bookstackapp/bookstack/raw/$TARGET_VERSION_REMOTE
@@ -40,6 +40,9 @@ sed -e "s/stdenv\.lib/lib/g" \
 sed -e '7s/stdenv writeTextFile/stdenv lib writeTextFile/' \
     -i composition.nix
 
+# fix missing quotation marks in URLs in php-packages.nix
+sed -r "s/(https:\/\/.*);/\"\1\";/g" -i php-packages.nix
+
 # fix missing newline
 echo "" >> composition.nix
 echo "" >> php-packages.nix
