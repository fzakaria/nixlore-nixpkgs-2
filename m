From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Tue, 19 Oct 2021 05:03:46 +0000
Message-ID: <113122.c946369314@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#issuecomment-946369314
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is relevant but for the past few weeks I've been getting liblog.so missing errors when trying to compile the ndk (using the latest nixos-unstable and ndk-bundle-21.4.7075529, although I've tried a few others)

```
autoPatchelfHook could not satisfy dependency liblog.so wanted by toolchains/llvm/prebuilt/linux-x86_64/lib64/clang/9.0.9/lib/linux/libclang_rt.scudo_minimal-x86_64-android.so
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
builder for '/nix/store/wrdqdg701skhgydcwnlkrxz8d9zxga43-ndk-bundle-21.4.7075529.drv' failed with exit code 1
cannot build derivation '/nix/store/5a58j691rwifc9k319vmpk6bw3khdwx3-androidsdk.drv': 1 dependencies couldn't be built
```

I'm not sure what would have changed between upgrades, or if there's something wrong on my end? I'm using:

```
  android = pkgs.androidenv.composeAndroidPackages {
    toolsVersion = "26.1.1";
    platformToolsVersion = "31.0.3";
    buildToolsVersions = [ "30.0.2" ];
    platformVersions = [ "29" "30" ];
    includeNDK = true;
    ndkVersions = [ "21.4.7075529" ];
    cmakeVersions = [ "3.10.2" ];
  };
```

Sorry if this is the wrong place for this, it was the only thing relevant I could find, and I wasn't sure if it warranted opening a new issue
