From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Fri, 19 Mar 2021 09:25:10 +0000
Message-ID: <116747.c802683090@nixpkgs.nixlore.dev>
In-Reply-To: <116747@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#issuecomment-802683090
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could just do this:
```patch
diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
index 8cfe534043c..43488c46285 100644
--- a/pkgs/development/mobile/gomobile/default.nix
+++ b/pkgs/development/mobile/gomobile/default.nix
@@ -2,7 +2,10 @@
 
 { xcodeWrapperArgs ? { }
 , xcodeWrapper ? xcodeenv.composeXcodeWrapper xcodeWrapperArgs
-, androidPkgs ? androidenv.androidPkgs_9_0.androidsdk }:
+, androidPkgs ? androidenv.composeAndroidPackages {
+    includeNDK = true;
+    ndkVersion = "21.3.6528147"; # WARNING: 22.0.7026061 is broken.
+  } }:
 
 buildGoModule {
   pname = "gomobile";
@@ -44,8 +47,8 @@ buildGoModule {
     ln -s $src $out/src/golang.org/x/mobile
     wrapProgram $out/bin/gomobile \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ zlib ]}" \
-      --prefix PATH : "${androidPkgs}/bin" \
-      --set ANDROID_HOME "${androidPkgs}/libexec/android-sdk" \
+      --prefix PATH : "${androidPkgs.androidsdk}/bin" \
+      --set ANDROID_HOME "${androidPkgs.androidsdk}/libexec/android-sdk" \
       --set GOPATH $out
   '';
```
What do you think?
