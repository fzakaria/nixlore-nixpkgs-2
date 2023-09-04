From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate returning __splicedPackages when importing nixpkgs
Date: Mon, 04 Sep 2023 15:20:32 +0000
Message-ID: <251005.c1705439348@nixpkgs.nixlore.dev>
In-Reply-To: <251005@nixpkgs.nixlore.dev>
References: <251005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251005#issuecomment-1705439348
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a theory that we could do something like this to essentially fix all splicing problems:

```diff
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 3886ae04e492..e95a303bdc1a 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -288,4 +288,4 @@ let
 
 in
   # Return the complete set of packages.
-  lib.fix toFix
+  lib.fix (x: toFix (splicePackages x))
```
