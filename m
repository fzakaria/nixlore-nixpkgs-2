From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scrcpy: Allow using `adb` from PATH
Date: Tue, 25 Oct 2022 13:35:48 +0000
Message-ID: <197739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197739
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At the moment, `scrcpy` is [packaged](https://github.com/NixOS/nixpkgs/blob/b39fd6e4edef83cb4a135ebef98751ce23becc33/pkgs/misc/scrcpy/default.nix#L54) to use ADB from the `platform-tools` package.

It's common for Android developers to have a non-Nix Android SDK installation, with its own copy of ADB. In this situation, developing with the SDK tools and using `scrcpy` at the same time becomes difficult when there's a version mismatch between the two `adb`s. ADB starts a daemon, which needs to restart if a new version is used.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install a standalone copy of the Android SDK platform tools with a different ADB version to the `platform-tools` package
2. Run `adb devices`
3. Launch `scrcpy`. Note that the ADB daemon needs to restart.

### Expected behavior
One of the following solutions could work
1. The `scrcpy` package could remove the dependency on `platform-tools`, requiring a copy of ADB to be added to the PATH in any way.
2. The `scrcpy` package could expose another `scrcpy` executable that doesn't use the `platform-tools` ADB, in addition to the wrapped executable.
3. Implement option 1, and add another "`scrcpy-wrapped`" package that implements the current behaviour.

### Notify maintainers

@olejorgenb <[olejorgenb@yahoo.no](mailto:olejorgenb@yahoo.no)>

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - channels(user): `"darwin, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197739
