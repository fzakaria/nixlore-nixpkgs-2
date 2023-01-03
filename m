From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Tue, 03 Jan 2023 15:50:49 +0000
Message-ID: <208793.rc1060715392@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1060189400@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1060189400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1060715392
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

Also I just noticed
```xml
  <remotePackage obsolete="true" path="tools">
    <!--Generated from:ab bid:4333796 branch:git_studio-sdk-release-->
    <type-details xsi:type="generic:genericDetailsType"/>
    <revision>
      <major>26</major>
      <minor>1</minor>
      <micro>1</micro>
    </revision>
    <display-name>Android SDK Tools</display-name>
    <uses-license ref="android-sdk-license"/>
    <dependencies>
      <dependency path="patcher;v4"/>
      <dependency path="emulator"/>
      <dependency path="platform-tools">
        <min-revision>
          <major>20</major>
        </min-revision>
```
which means `tools` is depending on the `patcher`, `emulator`, and `platform-tools`. Let me create a commit to make them visible to the `tools`.
