From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: omit adding -D_FORTIFY_SOURCE if it would cause redefinition
Date: Sat, 29 Jul 2023 16:07:33 +0000
Message-ID: <246067.patch.8edad151748a@nixpkgs.nixlore.dev>
In-Reply-To: <246067@nixpkgs.nixlore.dev>
References: <246067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246067/commits/8edad151748a923c198b7671d9291c5725c46cdb
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't actually change behaviour as the way hardeningCFlags
are currently *prepended* to supplied params, the caller-supplied
value will win anyway, but in omitting our definition, we'll avoid
annoying (and potentially fatal) warnings
---
 .../build-support/cc-wrapper/add-hardening.sh | 37 +++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index 07ac6737f39d..a878c96207b3 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -46,22 +46,29 @@ fi
 for flag in "${!hardeningEnableMap[@]}"; do
   case $flag in
     fortify | fortify3)
-      # Use -U_FORTIFY_SOURCE to avoid warnings on toolchains that explicitly
-      # set -D_FORTIFY_SOURCE=0 (like 'clang -fsanitize=address').
-      hardeningCFlags+=('-O2' '-U_FORTIFY_SOURCE')
-      case $flag in
-        fortify)
-          if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling fortify >&2; fi
-          hardeningCFlags+=('-D_FORTIFY_SOURCE=2')
-        ;;
-        fortify3)
-          if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling fortify3 >&2; fi
-          hardeningCFlags+=('-D_FORTIFY_SOURCE=3')
-        ;;
-        *)
-          # Ignore unsupported.
+      if [[ " ${params[*]} " =~ " -D_FORTIFY_SOURCE=" ]]; then
+        # because hardeningCFlags are always *prepended* to supplied params, a
+        # supplied -D_FORTIFY_SOURCE= will override our value anyway, so skip
+        # adding ours here to avoid the redefinition warning (fatal if -Werror)
+        if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: NOT enabling fortify: already present in params >&2; fi
+      else
+        # Use -U_FORTIFY_SOURCE to avoid warnings on toolchains that explicitly
+        # set -D_FORTIFY_SOURCE=0 (like 'clang -fsanitize=address').
+        hardeningCFlags+=('-O2' '-U_FORTIFY_SOURCE')
+        case $flag in
+          fortify)
+            if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling fortify >&2; fi
+            hardeningCFlags+=('-D_FORTIFY_SOURCE=2')
           ;;
-      esac
+          fortify3)
+            if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling fortify3 >&2; fi
+            hardeningCFlags+=('-D_FORTIFY_SOURCE=3')
+          ;;
+          *)
+            # Ignore unsupported.
+            ;;
+        esac
+      fi
       ;;
     stackprotector)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling stackprotector >&2; fi
