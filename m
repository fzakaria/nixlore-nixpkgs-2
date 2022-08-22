From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `androidenv.emulateApp` `emulator` command fails with "No such file or directory"
Date: Mon, 22 Aug 2022 11:41:55 +0000
Message-ID: <187854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187854
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When emulating an app using nixpkgs 22.05, the `${sdk}/libexec/android-sdk/emulator/emulator -avd device -no-boot-anim -port $port $NIX_ANDROID_EMULATOR_FLAGS &` command in the `result/bin/run-test-emulator` script fails:

> /nix/store/0cg28sn9a5mkd4f5gcbm45sxvb8xk7l2-androidsdk/libexec/android-sdk/emulator/emulator: No such file or directory

Since this command runs in the background, the following `adb -s emulator-5554 wait-for-device` command waits forever.

The `emulator` executable does exist, so the error message is from running that executable, presumably a missing `/nix/store` conversion of a library path.

It looks like the most likely area is this: https://github.com/NixOS/nixpkgs/blob/4c8a3de137f9e1aa65fd7dba3778cd16003d75f2/pkgs/development/mobile/androidenv/emulator.nix#L43-L49

### Steps To Reproduce
Steps to reproduce the behavior:
1. Follow the reproduction and workaround steps in #187853

### Expected behavior

The emulator should run.

### Notify maintainers

@Artturin @svanderburg @turion @lucafavatella @erikarvstedt

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.2485.3d47bbaa26e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187854
