From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules-closure: don't ignore all deps if the first is builtin
Date: Sun, 09 Aug 2020 13:49:45 +0000
Message-ID: <95008.patch.5dba8f2465d6@nixpkgs.nixlore.dev>
In-Reply-To: <95008@nixpkgs.nixlore.dev>
References: <95008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95008/commits/5dba8f2465d645b1c679a6bd495831ff6ae90ee7
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version resulted in modules being omitted entirely
because the first dependency listed for them by modprobe was
built-in. Now, only the actual built-in modules will be ignored when
building the closure.
---
 pkgs/build-support/kernel/modules-closure.sh | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 220f3b00a771..37d0710d3278 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -23,11 +23,9 @@ closure=
 for module in $rootModules; do
     echo "root module: $module"
     deps=$(modprobe --config no-config -d $kernel --set-version "$version" --show-depends "$module" \
-        | sed 's/^insmod //') \
+        | sed 's/^insmod //; /^builtin/d') \
         || if test -z "$allowMissing"; then exit 1; fi
-    if [[ "$deps" != builtin* ]]; then
-        closure="$closure $deps"
-    fi
+    closure="$closure $deps"
 done
 
 echo "closure:"
