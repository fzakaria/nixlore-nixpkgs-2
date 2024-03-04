From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 04 Mar 2024 04:29:59 +0000
Message-ID: <190129.c1975679150@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1975679150
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following seems to be the intended build process (from https://github.com/dotnet/source-build/discussions/3524#discussioncomment-6264506)
```mermaid
flowchart LR
    bootstrap2xxSDK[MSFT-built 8.0.200 SDK]
    previouslySB1xxSDK["Previously source-built 8.0.10(N-1) SDK"]
    offline1xxSdkBuild{Build 8.0.10N}
    offline1xxSdk[8.0.10N SDK from source-built SDK]
    initial2xxSdkBuild{Build 8.0.200 SDK}
    initial2xxSdk[8.0.200 SDK from MSFT SDK]
    offline2xxSdkBuild{Build 8.0.200 SDK}
    offline2xxSdk[8.0.200 SDK from source-built SDK]

    
    previouslySB1xxSDK-->offline1xxSdkBuild-->offline1xxSdk
    offline1xxSdk-->initial2xxSdkBuild
    bootstrap2xxSDK-->initial2xxSdkBuild-->initial2xxSdk
    initial2xxSdk-->offline2xxSdkBuild-->offline2xxSdk
    offline1xxSdk-->offline2xxSdkBuild
```

So we'll probably need to maintain a separate 1xx build and then use that for 2xx, 3xx and so on.

This means builds for 2xx, 3xx and so on will likely be quite long as we'll need to source-build 2 SDK bands.

We probably also need to decide how far we'll source build (e.g. if 8.0.106 is out, will we do `8.0.101 -> 8.0.102 -> ... -> 8.0.106` or will we build 8.0.106 directly bootstrapping from MSFT distributed one?)
