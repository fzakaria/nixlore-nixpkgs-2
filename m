From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox_decrypt: unstable-2023-07-06 -> unstable-2023-07-26
Date: Fri, 28 Jul 2023 09:14:42 +0000
Message-ID: <245755.r1551696648@nixpkgs.nixlore.dev>
In-Reply-To: <245755@nixpkgs.nixlore.dev>
References: <245755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245755#pullrequestreview-1551696648
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```diff
diff --git a/pkgs/tools/security/firefox_decrypt/default.nix b/pkgs/tools/security/firefox_decrypt/default.nix
index ebc1b5b612e..88706c2d046 100644
--- a/pkgs/tools/security/firefox_decrypt/default.nix
+++ b/pkgs/tools/security/firefox_decrypt/default.nix
@@ -8,15 +8,15 @@
 
 buildPythonApplication rec {
   pname = "firefox_decrypt";
-  version = "unstable-2023-07-26";
+  version = "1.1.0";
 
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "unode";
     repo = pname;
-    rev = "a3b981efa86ce53503ddbbbd9181ea430965d148";
-    sha256 = "sha256-DRkhx6NIZ/RRxxw3/R+kZ13+IAqytBt9endEW9RvCq4=";
+    rev = "0931c0484d7429f7d4de3a2f5b62b01b7924b49f";
+    sha256 = "sha256-9HbH8DvHzmlem0XnDbcrIsMQRBuf82cHObqpLzQxNZM=";
   };
 
   nativeBuildInputs = [
```
There is [virtually no difference](https://github.com/unode/firefox_decrypt/compare/1.1.0...a3b981efa86ce53503ddbbbd9181ea430965d148) between version [1.1.0](https://github.com/unode/firefox_decrypt/releases/tag/1.1.0) and <https://github.com/unode/firefox_decrypt/commit/a3b981efa86ce53503ddbbbd9181ea430965d148> so we can just use 1.1.0 this time.

If we use the commit hash in `fetchFromGitHub { rev = ...` instead of `version` then *nix-update* can still update the package correctly.
