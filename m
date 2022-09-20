From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wrapProgram: preserve the original program filename
Date: Tue, 20 Sep 2022 14:35:52 +0000
Message-ID: <192086.patch.4ba9cf5e7508@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086/commits/4ba9cf5e7508a1ef5197202433b9d137356fa3c6
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of renaming the program `.original-wrapped`, move it to
`.wrapped/original`, preserving the original filename.

This simple change avoids a number of issues (that required patching
many programs in Nixpkgs) related to `argv[0]` being different from
the actual executable filename.
---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 84e5ecee2909..d551f8f6657f 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -207,15 +207,22 @@ filterExisting() {
 # Syntax: wrapProgram <PROGRAM> <MAKE-WRAPPER FLAGS...>
 wrapProgram() { wrapProgramShell "$@"; }
 wrapProgramShell() {
-    local prog="$1"
-    local hidden
+    local prog="$1"   # program to wrap
+    local hidden_dir  # directory where the unwrapped program is kept
+    local hidden      # the unwrapped program itself
 
     assertExecutable "$prog"
 
-    hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
+    hidden_dir="$(dirname "$prog")/.wrapped"
+    hidden="$hidden_dir/$(basename "$prog")"
+
+    # Append underscores in case the program has already
+    # been wrapped (multiple times) before this call.
     while [ -e "$hidden" ]; do
       hidden="${hidden}_"
     done
+
+    mkdir -p "$hidden_dir"
     mv "$prog" "$hidden"
-    makeWrapper "$hidden" "$prog" --inherit-argv0 "${@:2}"
+    makeWrapper "$hidden" "$prog" "${@:2}"
 }
