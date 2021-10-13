From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake/setup-hook.sh: don't change timestamp of unmodified files
Date: Wed, 13 Oct 2021 07:50:45 +0000
Message-ID: <141465.patch.7d096cbeb7b1@nixpkgs.nixlore.dev>
In-Reply-To: <141465@nixpkgs.nixlore.dev>
References: <141465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141465/commits/7d096cbeb7b15e724cb0040fe52a8eddff7370a4
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed the problem in non-deterministic plasma5Packages.kirigami2 package:

    $ nix build -f . plasma5Packages.kirigami2 --rebuild
    $ diffoscope ... ....check
    --- ...-kirigami2-5.85.0/share/kdevappwizard/templates/kirigami.tar.bz2
    +++ ...-kirigami2-5.85.0.check/share/kdevappwizard/templates/kirigami.tar.bz2
    ─ kirigami.tar
    ├── file list
    │ @@ -1,16 +1,16 @@
    │ -drwxr-xr-x   0        0        0        0 2021-10-10 00:56:49.334166 ./
    │ --rw-r--r--   0        0        0      974 2021-10-10 00:56:49.333166 ./CMakeLists.txt
    │ +drwxr-xr-x   0        0        0        0 2021-10-13 07:37:14.344414 ./
    │ +-rw-r--r--   0        0        0      974 2021-10-13 07:37:14.343414 ./CMakeLists.txt

It happens because cmake/setup-hook.sh always updates timestamp for
this template CMakeLists.txt file. Instead of working it around in
leaf package let's avoid changing any attributes on original
CMakeLists.txt if it was not modified by a sed statement.

While at it log file names that are actually changed by sed statement.
---
 .../tools/build-managers/cmake/setup-hook.sh          | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cmake/setup-hook.sh b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
index 89e8e0e197a0..a6960346db74 100755
--- a/pkgs/development/tools/build-managers/cmake/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/cmake/setup-hook.sh
@@ -8,7 +8,16 @@ fixCmakeFiles() {
     find "$1" \( -type f -name "*.cmake" -o -name "*.cmake.in" -o -name CMakeLists.txt \) -print |
         while read fn; do
             sed -e 's^/usr\([ /]\|$\)^/var/empty\1^g' -e 's^/opt\([ /]\|$\)^/var/empty\1^g' < "$fn" > "$fn.tmp"
-            mv "$fn.tmp" "$fn"
+            if cmp -s "$fn.tmp" "$fn"; then
+                # Don't touch original file it it was unchanged.
+                # This way we preserve original timestamps that
+                # sometimes leak out to tarballs like in
+                # plasma5Packages.kirigami2 case.
+                rm "$fn.tmp"
+            else
+                echo "fixed '${fn}'"
+                mv "$fn.tmp" "$fn"
+            fi
         done
 }
 
