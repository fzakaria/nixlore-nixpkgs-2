From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/88] cups: Apply patch for CVE-2023-32324
Date: Sun, 18 Jun 2023 16:11:42 +0000
Message-ID: <238445.patch.76788e995cc8@nixpkgs.nixlore.dev>
In-Reply-To: <238445@nixpkgs.nixlore.dev>
References: <238445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238445/commits/76788e995cc883cbbde421f173f42a7537f13380
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves a heap buffer overflow in the log formatter, when the log level
is set to DEBUG.

https://www.openwall.com/lists/oss-security/2023/06/01/1

Fixes: CVE-2023-32324
(originally cherry picked from commit
742a54efe2ad6447384baded0d8cb5a29e5a84df)
---
 pkgs/misc/cups/CVE-2023-32324.patch | 18 ++++++++++++++++++
 pkgs/misc/cups/default.nix          |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/misc/cups/CVE-2023-32324.patch

diff --git a/pkgs/misc/cups/CVE-2023-32324.patch b/pkgs/misc/cups/CVE-2023-32324.patch
new file mode 100644
index 000000000000..f299d10a9722
--- /dev/null
+++ b/pkgs/misc/cups/CVE-2023-32324.patch
@@ -0,0 +1,18 @@
+Upstream fd8bc2d32589d1fd91fe1c0521be2a7c0462109e omitting
+copyright-updating hunk so it applies to both versions we
+carry.
+
+diff --git a/cups/string.c b/cups/string.c
+index 0d4ed0f50..1dfc57436 100644
+--- a/cups/string.c
++++ b/cups/string.c
+@@ -735,6 +735,9 @@ _cups_strlcpy(char       *dst,		/* O - Destination string */
+   size_t	srclen;			/* Length of source string */
+ 
+ 
++  if (size == 0)
++    return (0);
++
+  /*
+   * Figure out how much room is needed...
+   */
diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index c844dbffee40..abd05923c2d6 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation rec {
       url = "https://github.com/OpenPrinting/cups/commit/411b6136f450a583ee08c3880fa09dbe837eb3f1.patch";
       sha256 = "sha256-dVopmr34c9N5H2ZZz52rXVnHQBuDTNo8M40x9455+jQ=";
     })
+  ] ++ [
+    ./CVE-2023-32324.patch
   ];
 
   postPatch = ''
