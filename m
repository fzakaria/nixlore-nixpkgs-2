From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.4 -> 2.0.5
Date: Tue, 10 Oct 2023 14:08:40 +0000
Message-ID: <260214.c1755504598@nixpkgs.nixlore.dev>
In-Reply-To: <260214@nixpkgs.nixlore.dev>
References: <260214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260214#issuecomment-1755504598
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think is a drawback of using `bundlerEnv`, for applications it's recommended to use `bundlerApp`:
```diff
--- i/pkgs/tools/security/ronin/default.nix
+++ w/pkgs/tools/security/ronin/default.nix
@@ -1,9 +1,20 @@
-{ lib, bundlerEnv, bundlerUpdateScript, defaultGemConfig, yasm }:
+{ lib, bundlerApp, bundlerUpdateScript, defaultGemConfig, yasm }:
 
-bundlerEnv {
-  name = "ronin";
+bundlerApp {
+  pname = "ronin";
   gemdir = ./.;
 
+  exes = [
+    "ronin"
+    "ronin-db"
+    "ronin-exploits"
+    "ronin-fuzzer"
+    "ronin-payloads"
+    "ronin-repos"
+    "ronin-vulns"
+    "ronin-web"
+  ];
+
   gemConfig = defaultGemConfig // {
     ronin-code-asm = attrs: {
       dontBuild = false;
@@ -15,11 +26,6 @@ bundlerEnv {
     };
   };
 
-  postBuild = ''
-    shopt -s extglob
-    rm $out/bin/!(ronin*)
-  '';
-
   passthru.updateScript = bundlerUpdateScript "ronin";
 ```
