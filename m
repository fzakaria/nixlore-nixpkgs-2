From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: wrap phase running actions of genericBuild
Date: Tue, 07 Nov 2023 17:33:16 +0000
Message-ID: <230874.r1718307101@nixpkgs.nixlore.dev>
In-Reply-To: <230874@nixpkgs.nixlore.dev>
References: <230874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230874#pullrequestreview-1718307101
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
hello> somePhase
hello> build failed in somePhase with exit code 1
hello> To attach install cntr and run the following command as root:
hello>    cntr attach -t command cntr-/nix/store/x82brk9g33fhnq33nwb9hl6s2zqmfzzh-hello-2.12.1
```

```diff
diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index f1b056faf640..c632ba1e9835 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -5,6 +5,7 @@
 , nixos
 , testers
 , hello
+, breakpointHook
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
         (nixos { environment.noXlibs = true; }).pkgs.hello;
   };
 
+  nativeBuildInputs = [ breakpointHook ];
+
+  buildPhase = ''
+    runPhase somePhase
+  '';
+
+  somePhase = ''exit 1'';
+
   passthru.tests.run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
 
   meta = with lib; {
```

`breakpointHook` uses `$curPhase` and it works

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
