From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] firefox-bin: Add Mac arch to updateScript
Date: Fri, 07 Oct 2022 09:44:19 +0000
Message-ID: <194908.patch.196494f6d505@nixpkgs.nixlore.dev>
In-Reply-To: <194908@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908/commits/196494f6d505c5b20c2fa4bd5f286d6ebe543ed3
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/update.nix           | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
index bdef9b125d07..911f35b5569f 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/update.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/update.nix
@@ -32,7 +32,7 @@ in writeScript "update-${pname}" ''
   tmpfile=`mktemp`
   url=${baseUrl}
 
-  # retriving latest released version
+  # retrieving latest released version
   #  - extracts all links from the $url
   #  - removes . and ..
   #  - this line remove everything not starting with a number
@@ -56,29 +56,36 @@ in writeScript "update-${pname}" ''
 
   # this is a list of sha256 and tarballs for both arches
   # Upstream files contains python repr strings like b'somehash', hence the sed dance
-  shasums=`cat $HOME/shasums | sed -E s/"b'([a-f0-9]{64})'?(.*)"/'\1\2'/ | grep tar.bz2`
+  shasums=`cat $HOME/shasums | sed -E s/"b'([a-f0-9]{64})'?(.*)"/'\1\2'/ | grep "\(tar.bz2\|dmg\)" | grep -v mac-EME-free`
 
   cat > $tmpfile <<EOF
   {
     version = "$version";
     sources = [
   EOF
-  for arch in linux-x86_64 linux-i686; do
-    # retriving a list of all tarballs for each arch
+  for arch in linux-x86_64 linux-i686 mac; do
+    if [ $arch = "mac" ]; then
+      suffix=" $version.dmg"
+    else
+      suffix="-$version.tar.bz2"
+    fi
+
+    # retrieving a list of all tarballs for each arch
     #  - only select tarballs for current arch
     #  - only select tarballs for current version
     #  - rename space with colon so that for loop doesnt
     #  - inteprets sha and path as 2 lines
     for line in `echo "$shasums" | \
                  grep $arch | \
-                 grep "${baseName}-$version.tar.bz2$" | \
+                 grep -i "${baseName}$suffix$" | \
+                 sed "s/Firefox /Firefox%20/" | \
                  tr " " ":"`; do
       # create an entry for every locale
       cat >> $tmpfile <<EOF
-      { url = "$url$version/`echo $line | cut -d":" -f3`";
-        locale = "`echo $line | cut -d":" -f3 | sed "s/$arch\///" | sed "s/\/.*//"`";
+      { url = "$url$version/`echo "$line" | cut -d":" -f3`";
+        locale = "`echo "$line" | cut -d":" -f3 | sed "s/$arch\///" | sed "s/\/.*//"`";
         arch = "$arch";
-        sha256 = "`echo $line | cut -d":" -f1`";
+        sha256 = "`echo "$line" | cut -d":" -f1`";
       }
   EOF
     done
