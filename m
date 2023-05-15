From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android upstream files corrupted/changed
Date: Mon, 15 May 2023 20:32:13 +0000
Message-ID: <232091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232091
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If I'm reading it correctly the checksums of the Android platform-tools changed (upstream)?

```
         specified: sha1-eERGsWJumn55r/CBiazQTiTIvXc=
            got:    sha1-fo8gWgz+V0/+y27EHmSW9TKCEf0=
error: 1 dependencies of derivation '/nix/store/61w16vaw5jq3hxq0z6cxsffv7d951rx0-platform-tools-34.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jkfkz26kddc5zsgzvs3mp7xsfm7kd7nx-android-sdk-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/34h0d3sf6x899by4p77xmiwvi293ln9k-nix-shell-env.drv' failed to build
```

**Edit**: but when I check manually:

```
> curl -s https://dl.google.com/android/repository/platform-tools_r34.0.1-linux.zip | sha1sum
7e8f205a0cfe574ffecb6ec41e6496f5328211fd  -
```

seems to match: https://github.com/NixOS/nixpkgs/blob/331097278592500c55e9c67fc505b42457cdfd75/pkgs/development/mobile/androidenv/repo.json#L15893

so I'm confused.

### Steps To Reproduce

Not sure how to do it from the CLI, but in our flake we're using:

```nix
  androidSdk =
    android-nixpkgs.sdk."${system}" (sdkPkgs: with sdkPkgs; [
      cmdline-tools-latest
      build-tools-30-0-3
      platform-tools
      platforms-android-31
      emulator
      ndk-bundle
      patcher-v4
      tools
    ]);
```

### Notify maintainers

@primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232091
