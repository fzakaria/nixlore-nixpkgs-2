From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `androidenv.emulateApp` does not install required package
Date: Mon, 22 Aug 2022 11:34:40 +0000
Message-ID: <187853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187853
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to emulate an app the resulting configuration does not include the requisite "package"[^1]. This results in the following error message:

> Error: Package path is not valid. Valid system image paths are:
> null

(Or a list of "packages" if any have been manually installed.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start from a fresh NixOS installation
2. Create [`default.nix`](https://github.com/NixOS/nixpkgs/files/9393834/default.nix.txt)
3. Run `nix-build && ./result/bin/run-test-emulator` in the `default.nix` directory

### Expected behavior

It should run an emulator with the app.

### Additional context

Workaround:

1. `cp result/bin/run-test-emulator .`
2. Add an `x` to the end of the first line of the script
3. Run the script, and note the last string in the `avdmanager create avd` command, which should be something like `'system-images;android-31;default;arm64-v8a'`
4. Run `sudo /nix/store/[…]-androidsdk/libexec/android-sdk/tools/bin/sdkmanager --install PACKAGE`, where `PACKAGE` is the string above (*with* the quotes)

### Notify maintainers

@svanderburg @lucafavatella @erikarvstedt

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

[^1]: That's what the Android help seems to call it, at least. Aka. "SDK-style path", aka. combination of image type, platform version, ABI version, and other guff, for example `system-images;android-31;default;arm64-v8a`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187853
