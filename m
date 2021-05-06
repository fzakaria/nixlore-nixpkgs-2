From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] plexamp: add update script to passthru.updateScript
Date: Thu, 06 May 2021 06:33:04 +0000
Message-ID: <121887.patch.14bb04ba62f5@nixpkgs.nixlore.dev>
In-Reply-To: <121887@nixpkgs.nixlore.dev>
References: <121887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121887/commits/14bb04ba62f5f65d25ba2293ad2a6617f1d93d49
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plexamp/default.nix       | 2 ++
 pkgs/applications/audio/plexamp/update-plexamp.sh | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index f8597798610a..25bf4ba66574 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -29,6 +29,8 @@ in appimageTools.wrapType2 {
       --replace 'Exec=AppRun' 'Exec=${pname}'
   '';
 
+  passthru.updateScript = ./update-plexamp.sh;
+
   meta = with lib; {
     description = "A beautiful Plex music player for audiophiles, curators, and hipsters";
     homepage = "https://plexamp.com/";
diff --git a/pkgs/applications/audio/plexamp/update-plexamp.sh b/pkgs/applications/audio/plexamp/update-plexamp.sh
index 64a15c5928f5..b6b8def1e310 100755
--- a/pkgs/applications/audio/plexamp/update-plexamp.sh
+++ b/pkgs/applications/audio/plexamp/update-plexamp.sh
@@ -38,7 +38,7 @@ sed -i "s@version = .*;@version = \"$VERSION\";@g" "$WORKING_NIX"
 
 if diff "$DEFAULT_NIX" "$WORKING_NIX"; then
   echo "WARNING: no changes"
-  exit 1
+  exit 0
 fi
 
 # update sha hash (convenietly provided)
