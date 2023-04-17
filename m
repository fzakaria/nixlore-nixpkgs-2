From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: add sortHunks
Date: Mon, 17 Apr 2023 23:35:18 +0000
Message-ID: <226279.c1512237057@nixpkgs.nixlore.dev>
In-Reply-To: <226279@nixpkgs.nixlore.dev>
References: <226279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226279#issuecomment-1512237057
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to remove `sortHunks` before passing on to `fetchurl`:

```patch
diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index 2639a7b50895..54ae99051c92 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -90,5 +90,5 @@ fetchurl ({
   '' + postFetch;
 } // builtins.removeAttrs args [
   "relative" "stripLen" "decode" "extraPrefix" "excludes" "includes" "revert"
-  "postFetch"
+  "postFetch" "sortHunks"
 ])
```
