From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Tue, 03 Jan 2023 15:45:45 +0000
Message-ID: <208793.rc1060710530@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1060189400@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1060189400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1060710530
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -2,7 +2,7 @@
>  , licenseAccepted ? false
>  }:
>  
> -{ toolsVersion ? "26.1.1"
> +{ cmdLineToolsVersion ? "8.0"
>  , platformToolsVersion ? "33.0.3"
>  , buildToolsVersions ? [ "33.0.1" ]
>  , includeEmulator ? false

These are the facts that can impact our decision here:
- `tools` is obsolete, but `sdkmanager` always download it in all SDKs.
- There are some old binaries in `tools` that are not available on any other packages, like `uiautomatorviewer`.
- There's only one version of `tools` available in `repo.json`.
- In the `repository2-1.xml`, which is the source for `repo.json`, you can find that `built-tools` are depending on `tools`. Notice `build-tools` is mandatory in the SDK. Maybe that's why `sdkmanager` keeps the `tools` in all SDKs.
```xml
  <remotePackage path="build-tools;30.0.3">
    <!--Generated from bid:6966805, branch:rvc-qpr1-release-->
    <type-details xsi:type="generic:genericDetailsType"/>
    <revision>
      <major>30</major>
      <minor>0</minor>
      <micro>3</micro>
    </revision>
    <display-name>Android SDK Build-Tools 30.0.3</display-name>
    <uses-license ref="android-sdk-license"/>
    <dependencies>
      <dependency path="tools"/>
    </dependencies>
```
so there's no choice for the version of `tools`, and that's why I choose a boolean instead of a nullable. Maybe it's a good idea in the future to read the `dependencies` and build up the packages tree, without asking people to fill out the dependencies by hand! Let me know what do you think.
