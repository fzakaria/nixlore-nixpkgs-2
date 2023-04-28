From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/versions: dateFormat init
Date: Fri, 28 Apr 2023 21:43:13 +0000
Message-ID: <228802.patch.0a8854df74f1@nixpkgs.nixlore.dev>
In-Reply-To: <228802@nixpkgs.nixlore.dev>
References: <228802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228802/commits/0a8854df74f168ad3da21d35437933924e42a83b
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/default.nix    |  2 +-
 lib/tests/misc.nix |  5 +++++
 lib/versions.nix   | 13 +++++++++++++
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 0424db36b2e9..8326fe3d4694 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -160,6 +160,6 @@ let
       fakeHash fakeSha256 fakeSha512
       nixType imap;
     inherit (self.versions)
-      splitVersion;
+      splitVersion dateFormat;
   });
 in lib
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 49336b8b9630..d511abd1659a 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -158,6 +158,11 @@ runTests {
     expected = "a\nb\nc\n";
   };
 
+  testDateFormat = {
+    expr = dateFormat "19700101";
+    expected = "1970-01-01";
+  };
+
   testSplitStringsSimple = {
     expr = strings.splitString "." "a.b.c.d";
     expected = [ "a" "b" "c" "d" ];
diff --git a/lib/versions.nix b/lib/versions.nix
index 986e7e5f9b37..8ade3555f3ac 100644
--- a/lib/versions.nix
+++ b/lib/versions.nix
@@ -61,4 +61,17 @@ rec {
     versionSuffix = lib.removePrefix numericVersion version;
   in lib.concatStringsSep "." (lib.take n (lib.splitVersion numericVersion ++ lib.genList (_: "0") n)) + versionSuffix;
 
+  /* Format date from YYYYMMDD to YYYY-MM-DD. This is usually used with a flake's input lastModifiedDate value.
+
+     Type: dateFormat :: String -> String
+
+     Example:
+       dateFormat "19700101"
+       => "1970-01-01"
+       dateFormat self.lastModifiedDate # (20230426163528)
+       => "2023-04-26"
+  */
+  dateFormat = d:
+    assert lib.assertMsg ((builtins.stringLength d) >= 8) "versions.dateFormat: date string length must be at least 8 characters long!";
+    builtins.concatStringsSep "-" (builtins.match "([0-9]{4})([0-9]{2})([0-9]{2})[0-9]*" d);
 }
