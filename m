From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.trivial: add earliestReleaseIsoDate and earliestReleaseIsoDateTime
Date: Mon, 02 Jan 2023 23:35:28 +0000
Message-ID: <208827.patch.9997ba26a252@nixpkgs.nixlore.dev>
In-Reply-To: <208827@nixpkgs.nixlore.dev>
References: <208827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208827/commits/9997ba26a25226f943ef41c0dc4363a26e7f1691
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These trivial string constants are useful for hardcoding build dates
other than 1970-01-01(T00:00:00Z).
---
 lib/default.nix |  3 ++-
 lib/trivial.nix | 20 ++++++++++++++++++++
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index f0f136adbc41..1b9cd655f6dd 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -69,7 +69,8 @@ let
     inherit (self.trivial) id const pipe concat or and bitAnd bitOr bitXor
       bitNot boolToString mergeAttrs flip mapNullable inNixShell isFloat min max
       importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
-      info showWarnings nixpkgsVersion version isInOldestRelease
+      info showWarnings nixpkgsVersion version
+      earliestReleaseIsoDate earliestReleaseIsoDateTime isInOldestRelease
       mod compare splitByAndCompare
       functionArgs setFunctionArgs isFunction toFunction
       toHexString toBaseDigits inPureEvalMode;
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 17e83d58b7d7..6c73e1b8905a 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -166,6 +166,26 @@ rec {
   /* Returns the current nixpkgs release number as string. */
   release = lib.strings.fileContents ../.version;
 
+  /* The earliest possible release date, in YYYY-MM-DD format.
+     (For example, 23.05 would be 2023-05-01).
+
+     This is useful if any derivations need hardcoded build dates, instead
+     of hardcoding things like 1970-01-01. */
+  earliestReleaseIsoDate = let
+    yyMm = let
+      split = lib.strings.splitString "." lib.trivial.release;
+    in
+      if builtins.length split == 2 then split else null;
+    yyyy = if yyMm == null then 1970 else
+      (lib.trivial.mod (lib.trivial.max (lib.strings.toIntBase10 (builtins.elemAt yyMm 0)) 0) 100) + 2000;
+    mm = if yyMm == null then 1 else
+      (lib.trivial.mod ((lib.trivial.max (lib.strings.toIntBase10 (builtins.elemAt yyMm 1)) 1) - 1) 12) + 1;
+  in
+    "${lib.strings.fixedWidthNumber 4 yyyy}-${lib.strings.fixedWidthNumber 2 mm}-01";
+
+  /** Like earliestReleaseIsoDate, but adds a constant suffix of T00:00:00Z. */
+  earliestReleaseIsoDateTime = "${lib.trivial.earliestReleaseDate}T00:00:00Z";
+
   /* The latest release that is supported, at the time of release branch-off,
      if applicable.
 
