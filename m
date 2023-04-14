From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Fri, 14 Apr 2023 16:04:52 +0000
Message-ID: <201027.c1508891859@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1508891859
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented granular artifact support. Unfortunately, `symlinkJoin` cannot be used as Flutter requires artifacts to be in the same SDK directory as the real `flutter` executable.

This brings the following benefits:
- Artifacts missing in the SDK tarball (such as prebuilts for linux-aarch64) can be obtained
- Artifacts can be patched more granularly (e.g. libflutter_linux_gtk is patchelf-ed for GTK3, and the linux-aarch64 assets have a postPatch to add some missing files)
- Minimal Flutter packages can be generated (e.g. `mkFlutterApp` only needs prebuilts for desktop Linux, and developers that don't care for desktop Linux can exclude the artifacts and dependencies)

To make the updater script, something along the lines of `nix-instantiate --eval --expr 'builtins.toJSON (import ./hashes.nix)'` can be done, where the resultant JSON keys can be turned into download URLs.

Flutter can be packaged with a custom artifact selection like so:

```nix
flutterPackages.stable.override {
  includedEngineAssets = {
    common = [ "flutter_patched_sdk" "flutter_patched_sdk_product" ];
    platform.android.arm64 = [ "profile" "release" ];
  };
}
```
