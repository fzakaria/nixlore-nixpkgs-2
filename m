From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.9.2 -> 1.10.0
Date: Tue, 25 Aug 2020 13:19:56 +0000
Message-ID: <96224.c680020376@nixpkgs.nixlore.dev>
In-Reply-To: <96224@nixpkgs.nixlore.dev>
References: <96224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96224#issuecomment-680020376
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating this. Note the breaking changes and the new binaries in `$out/bin/`. I'd suggest this patch in addition to the current:

```patch
diff --git c/pkgs/tools/security/gopass/default.nix i/pkgs/tools/security/gopass/default.nix
index 11337a49be4..5dbb0ce7fc6 100644
--- c/pkgs/tools/security/gopass/default.nix
+++ i/pkgs/tools/security/gopass/default.nix
@@ -42,8 +42,10 @@ buildGoModule rec {
   '';
 
   postFixup = ''
-    wrapProgram $out/bin/gopass \
-      --prefix PATH : "${wrapperPath}"
+    for bin in $out/bin/*; do
+      wrapProgram $bin \
+        --prefix PATH : "${wrapperPath}"
+    done
   '';
 
   meta = with stdenv.lib; {
```
