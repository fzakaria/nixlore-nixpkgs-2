From: "Luabee" <rynn@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Dont do linker script bs
Date: Wed, 03 May 2023 22:00:11 +0000
Message-ID: <229758.patch.6de757a009e0@nixpkgs.nixlore.dev>
In-Reply-To: <229758@nixpkgs.nixlore.dev>
References: <229758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229758/commits/6de757a009e03eb44a32c50a64cf45ac34219a0b
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/multiple-outputs.sh           | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index 1db12abc9b38..7eb6362f981c 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -190,17 +190,17 @@ _multioutStatics() {
 
     moveToOutput "lib/*.a" "${!outputStatic}"
 
-    local as=`find "${!outputStatic}/lib" -name "*.a" -type f`
-    local acount=`echo -n "$as" | wc -l`
-    if [ $acount != 0 ]; then
-        # Some of *.a files are linker scripts where moving broke the paths.
-        local output
-        for output in $(getAllOutputNames); do
-            if [ "${!output}" = "${!outputStatic}" ]; then continue; fi
-            sed "/^GROUP/s|${!output}/lib/lib|${!outputStatic}/lib/lib|g" \
-              -i $as
-        done
-    fi
+    # local as=`find "${!outputStatic}/lib" -name "*.a" -type f`
+    # local acount=`echo -n "$as" | wc -l`
+    # if [ $acount != 0 ]; then
+    #     # Some of *.a files are linker scripts where moving broke the paths.
+    #     local output
+    #     for output in $(getAllOutputNames); do
+    #         if [ "${!output}" = "${!outputStatic}" ]; then continue; fi
+    #         sed "/^GROUP/s|${!output}/lib/lib|${!outputStatic}/lib/lib|g" \
+    #           -i $as
+    #     done
+    # fi
 }
 
 # Make the "dev" propagate other outputs needed for development.
