From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: init at unstable-2020-09-10
Date: Tue, 15 Sep 2020 15:05:29 +0000
Message-ID: <97700.r488783255@nixpkgs.nixlore.dev>
In-Reply-To: <97700@nixpkgs.nixlore.dev>
References: <97700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97700#pullrequestreview-488783255
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```diff
diff --git a/pkgs/tools/misc/cod/default.nix b/pkgs/tools/misc/cod/default.nix
index 80961ae5bbc..2eb527a1d10 100644
--- a/pkgs/tools/misc/cod/default.nix
+++ b/pkgs/tools/misc/cod/default.nix
@@ -3,24 +3,22 @@
 buildGoPackage rec {
   pname = "cod";
   version = "unstable-2020-09-10";
-  rev = "ae68da08339471dd278d6df79abbfd6fe89a10fe";
-
-  goPackagePath = "cod";
 
+  goPackagePath = pname;
   goDeps = ./deps.nix;
 
   src = fetchFromGitHub {
     owner = "dim-an";
     repo = pname;
-    rev = "${rev}";
+    rev = "ae68da08339471dd278d6df79abbfd6fe89a10fe";
     sha256 = "1l3gn9v8dcy72f5xq9hwbkvkis0vp4dp8qyinsrii3acmhksg9v6";
   };
 
-  buildFlagsArray = [ "-ldflags=-X main.GitSha=${rev}" ];
+  buildFlagsArray = [ "-ldflags=-X main.GitSha=${src.rev}" ];
 
   meta = with lib; {
-    description = "cod is a completion daemon for bash/zsh";
-    homepage = "https://github.com/dim-an/cod";
+    description = "Tool for generating Bash/Zsh autocompletions based on `--help` output";
+    homepage = src.meta.homepage;
     license = licenses.asl20;
     maintainers = with maintainers; [ SuperSandro2000 ];
   };
```
