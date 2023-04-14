From: "camoles" <camoles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv.emulateApp is bringing very old revisions of android images
Date: Fri, 14 Apr 2023 10:30:17 +0000
Message-ID: <226133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226133
X-GitHub-Login: camoles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
emulateApp is fetching very old revisions of (at least some) android api levels images.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Save the code below as shell.nix
```
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/7ecf5641d3e8d77f971238e9ee3a58f5ea8fd6b2.tar.gz") {
      config.android_sdk.accept_license = true;
      config.allowUnfree = true;
   }
}:

with pkgs;

  let

    emulator = androidenv.emulateApp {
      name = "test-emulator";
      platformVersion = "26";
      abiVersion = "x86_64";
      systemImageType = "google_apis";
    };

  in

    mkShell {
      packages = [ emulator ];
      shellHook = ''
        export TMPDIR=/tmp;
        NIX_ANDROID_EMULATOR_FLAGS="-gpu swiftshader_indirect " run-test-emulator
        exit
      '';
    }
```
2. Run it with ```nix-shell shell.nix```

3. An android api level 26 (Android version 8.0) emulator should be spawn. In the terminal output it should be possible to find:
```
[=======================================] 100% Fetch remote repository...       
Available Android targets:
----------
id: 1 or "android-26"
     Name: Android API 26
     Type: Platform
     API level: 26
     Revision: 2
[=======================================] 100% Fetch remote repository...       
```

Which indicates that this is using Revision 2 of API level 26. If you create an emulator using the gui in android-studio, you can see the revision that is brought as of today is 16.

### Expected behavior
androidenv.emulateApp should be using revision 16 for API level 26.

### Additional context

In 2017, sdk-tools have been deprecated in favor of the new "command-line-tools"
https://developer.android.com/tools/releases/sdk-tools

I see [some work](https://github.com/NixOS/nixpkgs/commit/9c4e43ab70c506875684619f30d6d16f093e87d5) has been done by @hadilq to bring ```cmdline-tools``` to androidenv. But, the old ```tools``` is still there and I suspect being used to fetch information about the available releases? I am not sure about this but as you can see, androidenv.emulateApp is bringing revision 2 of api level 26 where it should be revision 16.

### Notify maintainers

I believe @hadilq was the last person to touch this, so maybe it is still fresh in his mind how this works

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9, NixOS, 22.11 (Raccoon), 22.11.3184.9b8e5abb183`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(user): `""`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226133
