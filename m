From: "iazel" <iazel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Sun, 21 Mar 2021 21:47:01 +0000
Message-ID: <117116.c803665375@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-803665375
X-GitHub-Login: iazel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I also tried to update this derivation and found a couple of things that would be good to merge in here too:
```diff
diff --git a/mkFlutter.nix b/mkFlutter.nix
index 4a7aa0d..61d1327 100644
--- a/mkFlutter.nix
+++ b/mkFlutter.nix
@@ -30,6 +30,7 @@
 , libXi
 , libXext
 , libGL
+, chromium
 , nspr
 , nss
 , systemd
@@ -45,7 +46,6 @@ let
 
     postPatch = ''
       patchShebangs --build ./bin/
-      find ./bin/ -executable -type f -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
     '';
 
     buildPhase = ''
@@ -104,6 +104,9 @@ let
         which
         xz
 
+        # needs chrome for web development
+        chromium
+
         # flutter test requires this lib
         libGLU
 
@@ -137,6 +140,7 @@ runCommand drvName
     #!${bash}/bin/bash
     export PUB_CACHE=''${PUB_CACHE:-"$HOME/.pub-cache"}
     export ANDROID_EMULATOR_USE_SYSTEM_LIBS=1
+    export CHROME_EXECUTABLE=${chromium}/bin/chromium
     ${fhsEnv}/bin/${drvName}-fhs-env ${flutter}/bin/flutter --no-version-check "$@"
   '';
   preferLocalBuild = true;
@@ -155,7 +159,6 @@ runCommand drvName
   };
 } ''
   mkdir -p $out/bin
-
   echo -n "$startScript" > $out/bin/${pname}
   chmod +x $out/bin/${pname}
 ''
```

More in details:
```diff
-      find ./bin/ -executable -type f -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
```
All executables files in `./bin` are actually shell scripts and `patchelf` will complain about it during compilation.

```diff
+    export CHROME_EXECUTABLE=${chromium}/bin/chromium
```
Flutter 2 will now have web development as a compilation target, hence `flutter doctor` will complain about it if no browser is present. `chromium` here looks like a good choice to avoid enable `allowUnfree`.

I also noticed that in `mkDerivation`, we do not specify the `version`, which should make the upgrade system not work as expected. I will therefore suggest to also add an:
```
inherit patches version;
```

Hope it was useful! ;)
