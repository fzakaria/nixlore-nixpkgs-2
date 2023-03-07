From: "Tanish2002" <Tanish2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault running Android emulator provided by androidenv.composeAndroidPackages
Date: Tue, 07 Mar 2023 13:17:35 +0000
Message-ID: <219745.c1458157853@nixpkgs.nixlore.dev>
In-Reply-To: <219745@nixpkgs.nixlore.dev>
References: <219745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219745#issuecomment-1458157853
X-GitHub-Login: Tanish2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the error on my setup as well. Here is my flake.nix
```nix
{
  description = "Flutter devshell";
  inputs = { flake-utils.url = "github:numtide/flake-utils"; };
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
        buildToolsVersion = "28.0.3";
        androidComposition = pkgs.androidenv.composeAndroidPackages {
          buildToolsVersions = [ buildToolsVersion ];
          platformVersions = [ "28" "31" ];
          abiVersions = [ "x86_64" ];
          includeEmulator = true;
          includeSystemImages = true;
          systemImageTypes = [ "google_apis_playstore" ];
          useGoogleAPIs = true;
        };
        androidSdk = androidComposition.androidsdk;
      in {
        devShell = with pkgs;
          mkShell {
            ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
            buildInputs = [ flutter androidSdk jdk11 ];
          };
      });
}
```
here is what happens when I do `emulator -avd "Pixel6Pro"`
```
INFO    | Android emulator version 31.3.14.0 (build_id 9322596) (CL:N/A)
emulator: INFO: Found systemPath /nix/store/r7kss2pcdiqrsnv46q8x4cxad48359ig-androidsdk/libexec/android-sdk/system-images/android-28/google_apis_playstore/x86_64/
INFO    | Duplicate loglines will be removed, if you wish to see each indiviudal line launch with the -log-nofilter flag.
queryCoreProfileSupport: swap interval not found
INFO    | configAndStartRenderer: setting vsync to 60 hz
WARNING | cannot add library /nix/store/cma58q6n83hdhn4bv4gzfmpabg4z2nbr-emulator-31.3.14/libexec/android-sdk/emulator/qemu/linux-x86_64/lib64/vulkan/libvulkan.so: failed
INFO    | added library /nix/store/cma58q6n83hdhn4bv4gzfmpabg4z2nbr-emulator-31.3.14/libexec/android-sdk/emulator/lib64/vulkan/libvulkan.so
WARNING | *** No gRPC protection active, consider launching with the -grpc-use-jwt flag.***
INFO    | Started GRPC server at 127.0.0.1:8554, security: Local, auth: none
INFO    | Advertising in: /run/user/1000/avd/running/pid_43588.ini
INFO    | setDisplayConfigs w 1440 h 3120 dpiX 560 dpiY 560
WARNING | change of renderer detected.
WARNING | EGL config mismatch, fallback to default configs
LLVM ERROR: Cannot select: intrinsic %llvm.x86.sse41.pblendvb
```

also it works if I use `-gpu swiftshader_indirect`
