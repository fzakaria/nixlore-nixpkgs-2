From: "John Loughran Colvin" <john.loughran.colvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluejeans-gui: fix version fetching in update script
Date: Thu, 07 Oct 2021 07:21:55 +0000
Message-ID: <140837.patch.aa55ef96ad61@nixpkgs.nixlore.dev>
In-Reply-To: <140837@nixpkgs.nixlore.dev>
References: <140837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140837/commits/aa55ef96ad611c4e1d69528399df1d91adb2110d
X-GitHub-Login: John-Colvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/bluejeans/update.sh       | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/bluejeans/update.sh b/pkgs/applications/networking/instant-messengers/bluejeans/update.sh
index 2c527462003e..eb5745bfd8aa 100755
--- a/pkgs/applications/networking/instant-messengers/bluejeans/update.sh
+++ b/pkgs/applications/networking/instant-messengers/bluejeans/update.sh
@@ -3,10 +3,8 @@
 
 set -eu -o pipefail
 
-version="$(curl -Ls https://www.bluejeans.com/download | \
-    pup 'a[aria-label~="Linux"] attr{href}' | \
-    #output contains *.deb and *.rpm
-    grep "\.rpm" | \
+version="$(curl -Ls https://www.bluejeans.com/downloads | \
+    pup 'a[href$=".rpm"] attr{href}' | \
     awk -F'[ ._ ]' '{printf $6"."$7"."$8"."$9"\n"}')"
 
 update-source-version bluejeans-gui "$version"
