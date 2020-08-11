From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wlroots 0.11.0 fails to build
Date: Tue, 11 Aug 2020 18:52:59 +0000
Message-ID: <95205.c672194080@nixpkgs.nixlore.dev>
In-Reply-To: <95205@nixpkgs.nixlore.dev>
References: <95205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95205#issuecomment-672194080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 46a1fc45d81..3d430ea6fad 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     # Copy the library to $examples
     mkdir -p $examples/lib
-    cp -P libwlroots* $examples/lib/
+    cp -rP libwlroots* $examples/lib/
   '';
 
   postFixup = ''
```

This works for me.
