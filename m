From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] darwin.signingUtils: move signDarwinBinariesIn from fixupOutputHooks to postFixupHooks
Date: Sun, 22 Aug 2021 21:18:55 +0000
Message-ID: <135345.patch.236fd9c90262@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345/commits/236fd9c90262fcbdcbedb9ee580a0473c79315c7
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to fix ghc build
---
 .../darwin/signing-utils/auto-sign-hook.sh          | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/signing-utils/auto-sign-hook.sh b/pkgs/os-specific/darwin/signing-utils/auto-sign-hook.sh
index 430aba8cdc7e..cca65661f8a9 100644
--- a/pkgs/os-specific/darwin/signing-utils/auto-sign-hook.sh
+++ b/pkgs/os-specific/darwin/signing-utils/auto-sign-hook.sh
@@ -1,4 +1,4 @@
-fixupOutputHooks+=('signDarwinBinariesIn $prefix')
+postFixupHooks+=(signDarwinBinariesInAllOutputs)
 
 # Uses signingUtils, see definition of autoSignDarwinBinariesHook in
 # darwin-packages.nix
@@ -14,7 +14,18 @@ signDarwinBinariesIn() {
     return 0
   fi
 
+  echo "signing $dir"
+
   while IFS= read -r -d $'\0' f; do
     signIfRequired "$f"
   done < <(find "$dir" -type f -print0)
 }
+
+# Apply fixup to each output.
+signDarwinBinariesInAllOutputs() {
+  local output
+
+  for output in $outputs; do
+     signDarwinBinariesIn "${!output}"
+  done
+}
