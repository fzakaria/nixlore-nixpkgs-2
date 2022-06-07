From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Tue, 07 Jun 2022 11:37:50 +0000
Message-ID: <176661.c1148549140@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1148549140
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM
> 
> Only part I wonder about is why libobjc and Libsystem were gotten from the source releases before, I think that's the biggest change?

It’s conditional based on the platform. On aarch64-darwin, they come from the SDK. What this change does is always get them from the 11.0 SDK regardless (while keeping the defaults for each platform as-is).

```nix
# Pick the source of libraries: either Apple's open source releases, or the
# SDK.
useAppleSDKLibs = stdenv.hostPlatform.isAarch64;

selectAttrs = attrs: names:
  lib.listToAttrs (lib.concatMap (n: if attrs ? "${n}" then [(lib.nameValuePair n attrs."${n}")] else []) names);

chooseLibs = (
  # There are differences in which libraries are exported. Avoid evaluation
  # errors when a package is not provided.
  selectAttrs (
    if useAppleSDKLibs
      then apple_sdk
      else appleSourcePackages
  ) ["Libsystem" "LibsystemCross" "libcharset" "libunwind" "objc4" "configd" "IOKit"]
) // {
  inherit (
    if useAppleSDKLibs
      then apple_sdk.frameworks
      else appleSourcePackages
  ) Security;
};
```
