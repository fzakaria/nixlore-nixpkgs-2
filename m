From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross compilation of freetype fails
Date: Wed, 16 Feb 2022 12:16:11 +0000
Message-ID: <160323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160323
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, sorry if this isn't right place for this, but I don't really know where else to ask.

I'm using the following nix file:
```nix
{}:

rec {
   # https://github.com/NixOS/nixpkgs/pull/113122
   tar = fetchTarball"https://github.com/s1341/nixpkgs/archive/android_prebuilt_working.tar.gz";
   pkgs = import tar {};
   android-i686 = import tar {
     crossSystem = {
       config = "i686-unknown-linux-android";
       rustc.config = "i686-linux-android";
       sdkVer = "29";
       ndkVer = "21";
       useAndroidPrebuilt = true;
     };
   };

   test = android-i686.stdenv.mkDerivation {
     name = "test";
     buildInputs = [ android-i686.freetype ];
     buildPhase = ''
       find ${android-i686.freetype.out}
     '';
   };
 }
```

with `nix-build -A test` outputs:

```
error: builder for '/nix/store/zihm0cxjl7p047wjzx6i6mrm49s1xzxz-bash-4.4-p23-i686-unknown-linux-android.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/gr25xalh7dz32zl6haw3636cp3kxhi6a-hook.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-pkg-config-0.29.2-i686-unknown-linux-android.drv-0/pkg-config-0.29.2/glib': Directory not empty
error: 1 dependencies of derivation '/nix/store/2mr2jwhxz56ym4mdv9xlb2x1i6zbc5wb-freetype-2.10.4-i686-unknown-linux-android.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rni4lz32s9igc7l332k13kj6wpx8zm1d-test-i686-unknown-linux-android.drv' failed to build
```

The freetype dependency seems to bring in a hook, that tries to compile bash for the host/target platform. Is there way to avoid this. Am I doing the cross-compilation wrong here? Other dependencies seems to compile fine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160323
