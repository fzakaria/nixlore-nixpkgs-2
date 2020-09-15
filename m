From: "JesusMtnez" <jesusmartinez93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coursier: add passthru.updateScript
Date: Tue, 15 Sep 2020 09:19:33 +0000
Message-ID: <98040.patch.0732b80f9b05@nixpkgs.nixlore.dev>
In-Reply-To: <98040@nixpkgs.nixlore.dev>
References: <98040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98040/commits/0732b80f9b05fd8a5f1ede9750731c19edceda67
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/coursier/default.nix | 2 ++
 pkgs/development/tools/coursier/update.sh   | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
index f30acee36675..80fbb4b70d24 100644
--- a/pkgs/development/tools/coursier/default.nix
+++ b/pkgs/development/tools/coursier/default.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     install -Dm755 ${zshCompletion version} $out/share/zsh/site-functions/_coursier
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with stdenv.lib; {
     homepage = "https://get-coursier.io/";
     description = "A Scala library to fetch dependencies from Maven / Ivy repositories";
diff --git a/pkgs/development/tools/coursier/update.sh b/pkgs/development/tools/coursier/update.sh
index 50a1ccbd6846..c5e832abfcf7 100755
--- a/pkgs/development/tools/coursier/update.sh
+++ b/pkgs/development/tools/coursier/update.sh
@@ -9,7 +9,7 @@ if [ ! -f "$ROOT/default.nix" ]; then
   exit 1
 fi
 
-COURSIER_VER=$(git ls-remote --tags --refs --sort=version:refname https://github.com/coursier/coursier | awk -F"/v" '{ print $NF }' | tail -1)
+COURSIER_VER=$(git -c 'versionsort.suffix=-' ls-remote --refs --tags --sort='version:refname' https://github.com/coursier/coursier | awk -F"/v" '{ print $NF }' | tail -1)
 sed -i "s/version = \".*\"/version = \"${COURSIER_VER}\"/" "$ROOT/default.nix"
 
 COURSIER_ZSH_URL="https://raw.githubusercontent.com/coursier/coursier/v${COURSIER_VER}/modules/cli/src/main/resources/completions/zsh"
