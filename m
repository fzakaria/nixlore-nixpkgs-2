From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NodeJS + Linux - IPC via webpack thread-loader is incorrectly received
Date: Mon, 17 Jul 2023 04:27:31 +0000
Message-ID: <243374.c1637359027@nixpkgs.nixlore.dev>
In-Reply-To: <243374@nixpkgs.nixlore.dev>
References: <243374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243374#issuecomment-1637359027
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for reporting and investigating this.
Would you mind trying the following? 
```diff
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -1,8 +1,8 @@
-{ callPackage, openssl, python3, enableNpm ? true }:
+{ callPackage, quictls, python3, enableNpm ? true }:
 
 let
   buildNodejs = callPackage ./nodejs.nix {
-    inherit openssl;
+    openssl = quictls;
     python = python3;
   }; 
```
