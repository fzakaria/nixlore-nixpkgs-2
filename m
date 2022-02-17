From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport release-21.11] types.singleLineStr: strings that don't contain '\n'"
Date: Thu, 17 Feb 2022 15:05:49 +0000
Message-ID: <160474.patch.f2943c9c3e93@nixpkgs.nixlore.dev>
In-Reply-To: <160474@nixpkgs.nixlore.dev>
References: <160474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160474/commits/f2943c9c3e935620620bb5a41a5d6ecd4fc94c56
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix                                  | 13 -------------
 nixos/modules/services/networking/ssh/sshd.nix |  2 +-
 2 files changed, 1 insertion(+), 14 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index cc3ac5fdf6fb..244cbb6b5354 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -300,19 +300,6 @@ rec {
       inherit (str) merge;
     };
 
-    # Allow a newline character at the end and trim it in the merge function.
-    singleLineStr =
-      let
-        inherit (strMatching "[^\n\r]*\n?") check merge;
-      in
-      mkOptionType {
-        name = "singleLineStr";
-        description = "(optionally newline-terminated) single-line string";
-        inherit check;
-        merge = loc: defs:
-          lib.removeSuffix "\n" (merge loc defs);
-      };
-
     strMatching = pattern: mkOptionType {
       name = "strMatching ${escapeNixString pattern}";
       description = "string matching the pattern ${pattern}";
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 52a1982b3f0a..004b4f99670f 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -30,7 +30,7 @@ let
 
     options.openssh.authorizedKeys = {
       keys = mkOption {
-        type = types.listOf types.singleLineStr;
+        type = types.listOf types.str;
         default = [];
         description = ''
           A list of verbatim OpenSSH public keys that should be added to the
