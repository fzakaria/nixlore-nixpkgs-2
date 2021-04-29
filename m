From: "s-ol" <s-ol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv.emulateApp fails to start emulator (libvulkan.so.1: full)
Date: Thu, 29 Apr 2021 10:19:17 +0000
Message-ID: <121146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121146
X-GitHub-Login: s-ol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Emulators created with `androidenv.emulateApp` do not start correctly and only show a black screen until manually quit. Vulkan errors on STDOUT/STDERR.

**To Reproduce**
1. create flake.nix:
```nix
{
  inputs = {
    nixpkgs.url = github:NixOS/nixpkgs/nixos-unstable;
  };

  outputs = { self, nixpkgs, ... } @ inputs:
    with import nixpkgs {
      system = "x86_64-linux";
      config.android_sdk.accept_license = true;
    }; rec {
      packages.x86_64-linux.emulator =
        (androidenv.emulateApp {
          name = "emulate-MyAndroidApp";
          platformVersion = "30";
          abiVersion = "x86";
          systemImageType = "google_apis_playstore";
          enableGPU = true;
        });

      defaultApp.x86_64-linux = {
        type = "app";
        program = "${packages.x86_64-linux.emulator}/bin/run-test-emulator";
      };
  };
}
```
2. run (`nix run`)

**Expected behavior**
The emulator should launch.

**Logs**
```
nix run
Looking for a free TCP port in range 5554-5584
We have a free TCP port: 5554
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/build-tools/30.0.3/package.xml. Probably the SDK is read-only
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/platform-tools/package.xml. Probably the SDK is read-only
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/platforms/android-30/package.xml. Probably the SDK is read-only
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/system-images/android-30/google_apis_playstore/x86/package.xml. Probably the SDK is read-only
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/tools/package.xml. Probably the SDK is read-only
Available Android targets:==============] 100% Fetch remote repository...
----------
id: 1 or "android-30"
     Name: Android API 30
     Type: Platform
     API level: 30
     Revision: 3
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/build-tools/30.0.3/package.xml. Probably the SDK is read-only
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/platform-tools/package.xml. Probably the SDK is read-only
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/platforms/android-30/package.xml. Probably the SDK is read-only
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/system-images/android-30/google_apis_playstore/x86/package.xml. Probably the SDK is read-only
Info: Exception while marshalling /nix/store/6y4rf9s4j8bhvp23kbyl74arkrgwjq19-androidsdk/libexec/android-sdk/tools/package.xml. Probably the SDK is read-only
Auto-selecting single ABI x86===========] 100% Fetch remote repository...
Do you wish to create a custom hardware profile? [no] Waiting until the emulator has booted the device and the package manager is ready...
emulator: Android emulator version 30.6.3.0 (build_id 7266284) (CL:N/A)
emulator: Requested console port 5554: Inferring adb port 5555.
handleCpuAcceleration: feature check for hvf
cannot add library /nix/store/axqq54w61jy1b38pakg1a15s63zjxwmd-emulator-30.6.3/libexec/android-sdk/emulator/qemu/linux-x86_64/lib64/vulkan/libvulkan.so: failed
added library /nix/store/axqq54w61jy1b38pakg1a15s63zjxwmd-emulator-30.6.3/libexec/android-sdk/emulator/lib64/vulkan/libvulkan.so
cannot add library /nix/store/axqq54w61jy1b38pakg1a15s63zjxwmd-emulator-30.6.3/libexec/android-sdk/emulator/lib64/vulkan/libvulkan.so.1: full
emulator: ERROR: VkCommonOperations.cpp:537: Failed to create Vulkan instance.
queryCoreProfileSupport: swap interval not found
Your emulator is out of date, please update by launching Android Studio:
 - Start Android Studio
 - Select menu "Tools > Android > SDK Manager"
 - Click "SDK Tools" tab
 - Check "Android Emulator" checkbox
 - Click "OK"
```

**Additional context**
This happens both with and without `enableGPU = true`. Vulkan is working on my AMD GPU system, `vkcube` in `nix-shell -p vulkan-tools` works ok. I have tried adding the `libvulkan.so` or `libvulkan.so.1` from `vulkan-loader` to `LD_PRELOAD_PATH` (the ones used by `vkcube`, as revealed by `ldd $(which vkcube)`, but that also did not help and the output was still the same, including the "added library" and "cannot add library" lines.

**Notify maintainers**
I could not find any `meta.maintainers`, but it appears that @svanderburg and @erikarvstedt did extensive work on `emulateApp` and/or `androidenv` in general.

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"`
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 20.09.3765.d6f63659a70 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(s-ol): `"nixos-unstable-21.03pre263749.b3616bd9640, nixos-21.03pre263749.b3616bd9640"`
 - channels(root): `"nixos-20.09.3765.d6f63659a70, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121146
