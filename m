From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo: use "predictable URLs" as src
Date: Wed, 05 Apr 2023 21:13:44 +0000
Message-ID: <224877.patch.0dd0b2103a25@nixpkgs.nixlore.dev>
In-Reply-To: <224877@nixpkgs.nixlore.dev>
References: <224877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224877/commits/0dd0b2103a25d2068462895faa852d535666a977
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how long codeberg.org already supports this.
I only just found out about them after a maintainer mentioned them in https://matrix.to/#/#forgejo-chat:matrix.org
Similar URLs are also used at https://forgejo.org/download/
---
 pkgs/applications/version-management/forgejo/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
index 346d17d8c794..c6164f5251b3 100644
--- a/pkgs/applications/version-management/forgejo/default.nix
+++ b/pkgs/applications/version-management/forgejo/default.nix
@@ -28,9 +28,7 @@ buildGoModule rec {
   version = "1.19.0-2";
 
   src = fetchurl {
-    name = "${pname}-src-${version}.tar.gz";
-    # see https://codeberg.org/forgejo/forgejo/releases
-    url = "https://codeberg.org/attachments/2bf497db-fa91-4260-9c98-5c791b6b397c";
+    url = "https://codeberg.org/forgejo/forgejo/releases/download/v${version}/forgejo-src-${version}.tar.gz";
     hash = "sha256-neDIT+V3qHR8xgP4iy4TJQ6PCWO3svpSA7FLCacQSMI=";
   };
 
@@ -105,7 +103,6 @@ buildGoModule rec {
           | { $version, html_url } + (.assets | map(select(.name | startswith($filename)) | {(.name | split(".") | last): .browser_download_url}) | add)' \
           <<< "$releases")
 
-        archive_url=$(jq -r .gz <<< "$stable")
         checksum_url=$(jq -r .sha256 <<< "$stable")
         release_url=$(jq -r .html_url <<< "$stable")
         version=$(jq -r .version <<< "$stable")
@@ -120,7 +117,7 @@ buildGoModule rec {
         sha256=$(curl "$checksum_url" --silent | cut --delimiter " " --fields 1)
         sri_hash=$(nix hash to-sri --type sha256 "$sha256")
 
-        update-source-version "${pname}" "$version" "$sri_hash" "$archive_url"
+        update-source-version "${pname}" "$version" "$sri_hash"
       '';
     });
   };
