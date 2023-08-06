From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: fix version ldflag
Date: Sun, 06 Aug 2023 06:17:06 +0000
Message-ID: <246659.c1666736929@nixpkgs.nixlore.dev>
In-Reply-To: <246659@nixpkgs.nixlore.dev>
References: <246659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246659#issuecomment-1666736929
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you also need to update testers.testVersion:
```diff 
--- i/pkgs/tools/text/d2/default.nix
+++ w/pkgs/tools/text/d2/default.nix
@@ -41,7 +41,10 @@ buildGoModule rec {
     export TESTDATA_ACCEPT=1
   '';
 
-  passthru.tests.version = testers.testVersion { package = d2; };
+  passthru.tests.version = testers.testVersion {
+    package = d2;
+    version = "v${version}";
+  };
 
   meta = with lib; {
     description = "A modern diagram scripting language that turns text to diagrams";

```
