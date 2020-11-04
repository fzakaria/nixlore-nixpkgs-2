From: =?utf-8?q?Jaume_Delcl=C3=B2s_Coll?= <cosarara@cosarara.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dosemu: fix indent, platforms, and maintainer listing
Date: Wed, 04 Nov 2020 19:30:43 +0000
Message-ID: <102819.patch.dc2e34075dbc@nixpkgs.nixlore.dev>
In-Reply-To: <102819@nixpkgs.nixlore.dev>
References: <102819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102819/commits/dc2e34075dbc0e5bf45c465745330857c76cf515
X-GitHub-Login: cosarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 ++++++
 pkgs/misc/emulators/dosemu2/default.nix | 18 +++++++++---------
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 94588050cc4a..aff185874b25 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1727,6 +1727,12 @@
     githubId = 2552981;
     name = "Jonas Hörsch";
   };
+  cosarara = {
+    email = "jaume@delclos.com";
+    github = "cosarara";
+    githubId = 1713879;
+    name = "Jaume Delclòs Coll";
+  };
   costrouc = {
     email = "chris.ostrouchov@gmail.com";
     github = "costrouc";
diff --git a/pkgs/misc/emulators/dosemu2/default.nix b/pkgs/misc/emulators/dosemu2/default.nix
index de6fe512ef05..8c574a3a1434 100644
--- a/pkgs/misc/emulators/dosemu2/default.nix
+++ b/pkgs/misc/emulators/dosemu2/default.nix
@@ -48,26 +48,26 @@ stdenv.mkDerivation {
   '';
 
   postUnpack = ''
-        sed -i -e "s|DATE=.*|DATE='Mon, 2 Nov 2020 15:49:15 +0300'|" "$sourceRoot/git-rev.sh"
-        sed -i -e "s:^}$:  prefix $prefix\n&:g" "$sourceRoot/compiletime-settings"
+    sed -i -e "s|DATE=.*|DATE='Mon, 2 Nov 2020 15:49:15 +0300'|" "$sourceRoot/git-rev.sh"
+    sed -i -e "s:^}$:  prefix $prefix\n&:g" "$sourceRoot/compiletime-settings"
   '';
 
   preConfigure = ''
-        ./autogen.sh
+    ./autogen.sh
   '';
 
   installPhase = ''
-        if [ -n "$prefix" ]; then
-          mkdir -p "$prefix";
-        fi;
-        make SHELL="$(which bash)" PREFIX="$prefix" install
-
+    if [ -n "$prefix" ]; then
+      mkdir -p "$prefix";
+    fi;
+    make SHELL="$(which bash)" PREFIX="$prefix" install
   '';
 
   meta = with stdenv.lib; {
     description = "DOS emulator for linux";
     homepage = "http://dosemu2.github.io/dosemu2/";
     license = licenses.gpl2Only;
-    maintainers = [ "Jaume Delclòs Coll <jaume@delclos.com>" ];
+    maintainers = [ maintainers.cosarara ];
+    platforms = [ "x86_64-linux" ];
   };
 }
