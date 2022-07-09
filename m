From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Sat, 09 Jul 2022 15:26:30 +0000
Message-ID: <180299.c1179561827@nixpkgs.nixlore.dev>
In-Reply-To: <180299@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#issuecomment-1179561827
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew 's suggestions plus a license tweak

```patch
diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index 1a9c16d587b..04124379b14 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -30,16 +30,16 @@ stdenvNoCC.mkDerivation rec {
     sha256 = dist.sha256;
   };
 
-  sourceRoot = ".";
-  unpackCmd = "unzip bun-${dist.shortName}-${dist.arch}.zip";
+  strictDeps = true;
+  nativeBuildInputs = [ unzip ] ++ lib.optionals stdenvNoCC.isLinux [ autoPatchelfHook ];
+  buildInputs = [ openssl ];
+
   dontConfigure = true;
   dontBuild = true;
-  nativeBuildInputs = if stdenvNoCC.isLinux then [ autoPatchelfHook ] else [];
-  buildInputs = [ unzip openssl ];
 
   installPhase = ''
     runHook preInstall
-    install -Dm 755 ./bun-${dist.shortName}-${dist.arch}/bun $out/bin
+    install -Dm 755 ./bun $out/bin/bun
     runHook postInstall
   '';
 
@@ -52,8 +52,8 @@ stdenvNoCC.mkDerivation rec {
       All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
     '';
     license = with licenses; [
-      mit #bun core
-      lgpl2 #javascriptcore and webkit
+      mit # bun core
+      lgpl21Only # javascriptcore and webkit
     ];
     maintainers = with maintainers; [ DAlperin jk ];
     platforms = builtins.attrNames dists;
```
