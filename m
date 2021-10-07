From: "John Loughran Colvin" <john.loughran.colvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluejeans-gui: fixup for #140837 getting version from upstream
Date: Thu, 07 Oct 2021 10:43:33 +0000
Message-ID: <140852.patch.7ce4c5529e21@nixpkgs.nixlore.dev>
In-Reply-To: <140852@nixpkgs.nixlore.dev>
References: <140852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140852/commits/7ce4c5529e21437c0937ff7681dd193dbe9c9c2c
X-GitHub-Login: John-Colvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/bluejeans/update.sh           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/bluejeans/update.sh b/pkgs/applications/networking/instant-messengers/bluejeans/update.sh
index eb5745bfd8aa..3bb7d309e875 100755
--- a/pkgs/applications/networking/instant-messengers/bluejeans/update.sh
+++ b/pkgs/applications/networking/instant-messengers/bluejeans/update.sh
@@ -5,6 +5,8 @@ set -eu -o pipefail
 
 version="$(curl -Ls https://www.bluejeans.com/downloads | \
     pup 'a[href$=".rpm"] attr{href}' | \
+    # output contains app and events
+    grep "desktop-app" | \
     awk -F'[ ._ ]' '{printf $6"."$7"."$8"."$9"\n"}')"
 
 update-source-version bluejeans-gui "$version"
