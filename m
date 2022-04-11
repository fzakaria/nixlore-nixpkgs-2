From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/strings: add repeat helper
Date: Mon, 11 Apr 2022 21:02:29 +0000
Message-ID: <168327.patch.2a054da32988@nixpkgs.nixlore.dev>
In-Reply-To: <168327@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327/commits/2a054da32988b09240df39d6dec2e07edcac3435
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix    | 14 ++++++++++++++
 lib/tests/misc.nix | 15 +++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index 11066890ec3d..effb6fb8f511 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -126,6 +126,20 @@ rec {
     # List of input strings
     list: concatStringsSep sep (lib.imap1 f list);
 
+  /* Generate a string by repeating a given string a given number of times.
+
+     Type: repeat :: string -> int -> string
+
+     Example:
+       repeat "Nix" 3
+       => "NixNixNix"
+  */
+  repeat =
+    # Number of times to repeat the string
+    n:
+    # String to repeat
+    s: concatMapStrings (lib.const s) (lib.range 0 (n - 1));
+
   /* Construct a Unix-style, colon-separated search path consisting of
      the given `subDir` appended to each of the given paths.
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index fcccf89cc888..d4218b222a97 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -154,6 +154,21 @@ runTests {
     expected = "a,b,c";
   };
 
+  testRepeat = {
+    expr = strings.repeat 5 "nix";
+    expected = "nixnixnixnixnix";
+  };
+
+  testRepeatZeroTimes = {
+    expr = strings.repeat 0 "A";
+    expected = "";
+  };
+
+  testRepeatEmptyString = {
+    expr = strings.repeat 1000 "";
+    expected = "";
+  };
+
   testSplitStringsSimple = {
     expr = strings.splitString "." "a.b.c.d";
     expected = [ "a" "b" "c" "d" ];
