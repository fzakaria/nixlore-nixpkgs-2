From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ec2-metadata-fetcher: Unconditionally download from IMDS
Date: Sat, 29 Aug 2020 09:49:06 +0000
Message-ID: <96593.patch.d725a834da9d@nixpkgs.nixlore.dev>
In-Reply-To: <96593@nixpkgs.nixlore.dev>
References: <96593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96593/commits/d725a834da9d44f48eddf0dad5c97fdc9f2d87bd
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Busybox wget will overwrite the files if they exist, and re-fetching
user-data and meta-data avoids surprising behaviour when an instance
references stale data on reboot.

Example: Without this commit, it's possible to:

1. Create an EC2 image with configuration in user data;
2. Stop that image;
3. Change the user data in the EC2 Management Console;
4. Restart the image;
5. Note that the original user data is re-applied, not the new user data.
---
 .../virtualisation/ec2-metadata-fetcher.nix   | 24 ++++---------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
index d3137dfcf4c3..9e288e18ff6b 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
@@ -23,23 +23,9 @@ in
 
   ${if useImdsToken then fetchImdsToken else ""}
 
-  if ! [ -e "$metaDir/ami-manifest-path" ]; then
-    $wgetCmd -O "$metaDir/ami-manifest-path" $imds/meta-data/ami-manifest-path
-  fi
-
-  if ! [ -e "$metaDir/user-data" ]; then
-    $wgetCmd -O "$metaDir/user-data" $imds/user-data && chmod 600 "$metaDir/user-data"
-  fi
-
-  if ! [ -e "$metaDir/hostname" ]; then
-    $wgetCmd -O "$metaDir/hostname" $imds/meta-data/hostname
-  fi
-
-  if ! [ -e "$metaDir/public-ipv4" ]; then
-    $wgetCmd -O "$metaDir/public-ipv4" $imds/meta-data/public-ipv4
-  fi
-
-  if ! [ -e "$metaDir/public-keys-0-openssh-key" ]; then
-    $wgetCmd -O "$metaDir/public-keys-0-openssh-key" $imds/meta-data/public-keys/0/openssh-key
-  fi
+  $wgetCmd -O "$metaDir/ami-manifest-path" $imds/meta-data/ami-manifest-path
+  $wgetCmd -O "$metaDir/user-data" $imds/user-data && chmod 600 "$metaDir/user-data"
+  $wgetCmd -O "$metaDir/hostname" $imds/meta-data/hostname
+  $wgetCmd -O "$metaDir/public-ipv4" $imds/meta-data/public-ipv4
+  $wgetCmd -O "$metaDir/public-keys-0-openssh-key" $imds/meta-data/public-keys/0/openssh-key
 ''
