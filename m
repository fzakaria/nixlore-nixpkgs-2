From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv should replace hardcoded /bin/ls references in build-tools
Date: Fri, 25 Mar 2022 19:50:42 +0000
Message-ID: <165783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165783
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to https://github.com/tadfisher/android-nixpkgs/issues/33, androidenv generates Android SDKs where `d8` and `apksigner` from build-tools fails to run because of hardcoded references to `/bin/ls`:

```
$ nix --version
nix (Nix) 2.7.0
$ cat flake.nix
{
  description = "Gio build environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.android_sdk.accept_license = true;
        };
        androidComposition = pkgs.androidenv.composeAndroidPackages {
          platformVersions = [ "31" ];
          abiVersions = [ "armeabi-v7a" "arm64-v8a" "x86_64" ];
          includeNDK = true;
          ndkVersions = [ "22.0.7026061" ];
        };
      in
      {
        devShell = pkgs.mkShell {
          buildInputs = [
            androidComposition.androidsdk
          ];
        };
      }
    );
}
$ nix develop
$ rg --follow 'bin.ls' $ANDROID_SDK_ROOT/build-tools
/nix/store/bqk9x92pk14d07hd1mnqw0807fm3lzg1-android-sdk-env/share/android-sdk/build-tools/31.0.0/d8
21:    newProg=`/bin/ls -ld "${prog}"`

/nix/store/bqk9x92pk14d07hd1mnqw0807fm3lzg1-android-sdk-env/share/android-sdk/build-tools/31.0.0/apksigner
21:    newProg=`/bin/ls -ld "${prog}"`

/nix/store/bqk9x92pk14d07hd1mnqw0807fm3lzg1-android-sdk-env/share/android-sdk/build-tools/31.0.0/mainDexClasses
44:    newProg=`/bin/ls -ld "${prog}"`
```

I tried to patch in

```
$ git diff
diff --git pkgs/development/mobile/androidenv/build-tools.nix pkgs/development/mobile/androidenv/build-tools.nix
index 536a025d15b..12448e03004 100644
--- pkgs/development/mobile/androidenv/build-tools.nix
+++ pkgs/development/mobile/androidenv/build-tools.nix
@@ -16,6 +16,9 @@ deployAndroidPackage {

     wrapProgram $PWD/mainDexClasses \
       --prefix PATH : ${pkgs.jdk8}/bin
+
+    substituteInPlace $PWD/d8 \
+      --replace "/bin/ls" "${pkgs.coreutils}/bin/ls"
   '';
   noAuditTmpdir = true; # The checker script gets confused by the build-tools path that is incorrectly identified as a reference to /build
 }
```

combined with

```
$ nix develop --override-input nixpkgs /path/to/my/nixpkgs
```

but that didn't have any effect on the resulting `d8` binary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165783
