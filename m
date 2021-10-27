From: "Clemens Lutz" <lutzcle@cml.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: Update updater script for new Zoom version syntax
Date: Wed, 27 Oct 2021 13:35:46 +0000
Message-ID: <143154.patch.066018f6e148@nixpkgs.nixlore.dev>
In-Reply-To: <143154@nixpkgs.nixlore.dev>
References: <143154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143154/commits/066018f6e1483995c4510fced3a01566370e3fdb
X-GitHub-Login: LutzCle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 5.8.0 (16) the zoom.us version naming scheme has changed.
Instead of x.y.z (a.b), the new scheme is x.y.z (a).

This commit adapts the awk script to extract versions from the new
naming scheme.
---
 .../networking/instant-messengers/zoom-us/update.sh             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/update.sh b/pkgs/applications/networking/instant-messengers/zoom-us/update.sh
index 6ef9ec32538f..3ec1cccd0d64 100755
--- a/pkgs/applications/networking/instant-messengers/zoom-us/update.sh
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/update.sh
@@ -5,6 +5,6 @@ set -eu -o pipefail
 
 version="$(curl -Ls https://zoom.us/download\?os\=linux | \
   pup '.linux-ver-text text{}' | \
-  awk -F'[ ().]' '{printf $2"."$3"."$6"."$7"\n"}')"
+  awk -F'[ ().]' '{printf $2"."$3"."$4"."$6"\n"}')"
 
 update-source-version zoom-us "$version"
