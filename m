From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] gcc: use boolToString instead of bash if-then-else
Date: Fri, 16 Jun 2023 09:34:16 +0000
Message-ID: <238069.patch.cb4906c27301@nixpkgs.nixlore.dev>
In-Reply-To: <238069@nixpkgs.nixlore.dev>
References: <238069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238069/commits/cb4906c273010cb8fa1a9ba7801ddd945eb908df
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/gcc/common/builder.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 45bf3ddd2081..e8778749e212 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -140,17 +140,11 @@ in {
             )
         fi
 
-        if test "$withoutTargetLibc" == 1; then
-            # We don't want the gcc build to assume there will be a libc providing
-            # limits.h in this stage
-            makeFlagsArray+=(
-                'LIMITS_H_TEST=false'
-            )
-        else
-            makeFlagsArray+=(
-                'LIMITS_H_TEST=true'
-            )
-        fi
+        # We don't want the gcc build to assume there will be a libc providing
+        # limits.h in this stage
+        makeFlagsArray+=(
+            'LIMITS_H_TEST=${lib.boolToString (!finalAttrs.withoutTargetLibc)}'
+        )
     fi
 
     eval "$oldOpts"
