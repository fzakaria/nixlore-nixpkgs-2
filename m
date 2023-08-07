From: "SpriteOvO" <SpriteOvO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: install with bundle binaries
Date: Mon, 07 Aug 2023 08:50:18 +0000
Message-ID: <247542.c1667457741@nixpkgs.nixlore.dev>
In-Reply-To: <247542@nixpkgs.nixlore.dev>
References: <247542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247542#issuecomment-1667457741
X-GitHub-Login: SpriteOvO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this workaround locally, it works but dirty, now `which java` shows `/nix/store/x69p11piigd0mqacd6d1d8gssppz547z-jextract-unstable-2023-04-14/bin/java` which is apparently unexpected.

```diff
--- a/before.nix
+++ b/after.nix
@@ -1,16 +1,8 @@
   installPhase = ''
     runHook preInstall
 
-    install -D --mode=0444 --target-directory="$out/share/java" \
-      ./build/libs/org.openjdk.jextract-unspecified.jar
+    mkdir -p $out
+    cp -r ./build/jextract/* $out
 
     runHook postInstall
   '';
-
-  postFixup = ''
-    makeWrapper "${jdk20}/bin/java" "$out/bin/jextract" \
-      --add-flags "--enable-preview" \
-      --add-flags "--class-path $out/share/java/org.openjdk.jextract-unspecified.jar" \
-      --add-flags "-Djava.library.path=${llvmPackages.libclang.lib}/lib" \
-      --add-flags "org.openjdk.jextract.JextractTool"
-  '';
```
