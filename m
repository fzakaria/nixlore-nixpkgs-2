From: "mahmoudajawad" <mahmoudajawad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: androidenv with option "composeAndroidPackages.cmdLineToolsVersion = "10.0-rc04""
Date: Sun, 06 Aug 2023 02:46:40 +0000
Message-ID: <247436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247436
X-GitHub-Login: mahmoudajawad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Use following `flake.nix`:
```nix
{
description = "Android Development";
inputs = {
  nixpkgs.url = "github:NixOS/nixpkgs/23.05";
  flake-utils.url = "github:numtide/flake-utils";
};
outputs = { self, nixpkgs, flake-utils }:
  flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = import nixpkgs {
        inherit system;
        config = {
          android_sdk.accept_license = true;
          allowUnfree = true;
        };
      };
      buildToolsVersion = "30.0.3";
      androidComposition = pkgs.androidenv.composeAndroidPackages {
        cmdLineToolsVersion = "10.0-rc04";
        toolsVersion = "26.1.1";
        platformToolsVersion = "33.0.3";
        buildToolsVersions = [ "30.0.3" ];
        includeEmulator = true;
        emulatorVersion = "31.3.10";
        platformVersions = [ "31" ];
        includeSources = false;
        includeSystemImages = true;
        systemImageTypes = [ "google_apis_playstore" ];
        abiVersions = [ "x86_64" ];
        cmakeVersions = [ "3.10.2" ];
        includeNDK = false;
        ndkVersions = [];
        useGoogleAPIs = true;
        useGoogleTVAddOns = false;
        includeExtras = [
          "extras;google;gcm"
        ];
      };

      androidSdk = androidComposition.androidsdk;
    in
    {
      devShell =
        with pkgs; mkShell rec {
          ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
          LD_LIBRARY_PATH="${pkgs.libglvnd}/lib";
          buildInputs = [
            androidSdk
            jdk11
            android-studio
          ];
        };
    });
}
```

2. Run `nix develop`
3. Build fails

### Build log

```
error: builder for '/nix/store/jarmdlichz09rx2vxryfawywygwxpmbl-androidsdk.drv' failed with exit code 1;
       last 10 log lines:
       >           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
       >           PosixPath('/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh/lib'),
       >           PosixPath('/nix/store/a9ndjg0b1ivi0av9m93vfkrndp7fqbw1-strip.sh/lib'),
       >           PosixPath('/nix/store/7wkshj58fcsl1f3zyi67qsxgl1p8nki1-gcc-wrapper-12.2.0/lib'),
       >           PosixPath('/nix/store/rbwalnmk5a6nj9mbldxzmj11gvacbrsi-binutils-wrapper-2.40/lib')],
       >  'paths': [PosixPath('.')],
       >  'recursive': True,
       >  'runtime_dependencies': []}
       > auto-patchelf: 0 dependencies could not be satisfied
       > find: '/nix/store/klrfg30kvvz898528hi5c3chg0pmpyhf-androidsdk/libexec/android-sdk/cmdline-tools/10.0-rc04/bin': No such file or directory
       For full logs, run 'nix log /nix/store/jarmdlichz09rx2vxryfawywygwxpmbl-androidsdk.drv'.
error: 1 dependencies of derivation '/nix/store/hwf9s6ggq38s73sdb73hfdfr5bgm0qa6-nix-shell-env.drv' failed to build
```

### Additional context

Setting `composeAndroidPackages.cmdLineToolsVersion` to prior versions works fine.

Could be related to https://github.com/NixOS/nixpkgs/issues/237721

### Notify maintainers

@hadilq 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05.2478.bd836ac5e5a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247436
