From: "Et7f3" <elie.brami@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: Allow to (un)define _FORTIFY_SOURCE to make ASan works.
Date: Wed, 14 Sep 2022 14:01:21 +0000
Message-ID: <191192.patch.553ca79d6322@nixpkgs.nixlore.dev>
In-Reply-To: <191192@nixpkgs.nixlore.dev>
References: <191192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191192/commits/553ca79d632230d474300ca30a1d1e68da1d1e2a
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/add-hardening.sh | 4 +++-
 pkgs/build-support/cc-wrapper/cc-wrapper.sh    | 4 ++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index e5d296f6c9c5..4b8ab5f14658 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -38,7 +38,9 @@ for flag in "${!hardeningEnableMap[@]}"; do
   case $flag in
     fortify)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling fortify >&2; fi
-      hardeningCFlags+=('-O2' '-D_FORTIFY_SOURCE=2')
+      if [ "${dontFortify}" -eq 0 ]; then
+        hardeningCFlags+=('-O2' '-D_FORTIFY_SOURCE=2')
+      fi
       ;;
     stackprotector)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling stackprotector >&2; fi
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 83b6817798f2..8934c3258ded 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -29,6 +29,9 @@ cc1=0
 cxxInclude=1
 cxxLibrary=1
 cInclude=1
+# ASan need to disable _FORTIFY_SOURCE to works
+# https://github.com/google/sanitizers/issues/247
+dontFortify=0
 
 expandResponseParams "$@"
 linkType=$(checkLinkType "${params[@]}")
@@ -46,6 +49,7 @@ while (( "$n" < "$nParams" )); do
         -nostdinc) cInclude=0 cxxInclude=0 ;;
         -nostdinc++) cxxInclude=0 ;;
         -nostdlib) cxxLibrary=0 ;;
+        *_FORTIFY_SOURCE*) dontFortify=1 ;;
         -x)
             case "$p2" in
                 *-header) dontLink=1 ;;
