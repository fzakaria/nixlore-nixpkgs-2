From: "jonathanlking" <jonathanlking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lima: 0.13.0 -> 0.14.2
Date: Thu, 05 Jan 2023 01:21:12 +0000
Message-ID: <206285.c1371626321@nixpkgs.nixlore.dev>
In-Reply-To: <206285@nixpkgs.nixlore.dev>
References: <206285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206285#issuecomment-1371626321
X-GitHub-Login: jonathanlking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I did a tiny bit more exploring earlier today (again, please take what I'm saying with extreme caution!).

Something concerning me was the `fatal error: 'Virtualization/Virtualization.h' file not found` error.

I _think_ prior to https://github.com/lima-vm/lima/commit/26793268c098b444fee50fefcaae0b495beb0a30 there was no dependency on macOS frameworks? (I'm not super confident about this claim). I _think_ you might need to use a different `callPackage` to make them available (if this isn't already happening), I got that impression from reading:

> To use it, reference `apple_sdk_11_0` instead of `apple_sdk` in your derivation and use `pkgs.darwin.apple_sdk_11_0.callPackage` instead of `pkgs.callPackage`. On Linux, this will have the same effect as `pkgs.callPackage`, so you can use `pkgs.darwin.apple_sdk_11_0.callPackage` regardless of platform.

on https://github.com/NixOS/nixpkgs/pull/176661/.

Anyway,  there is certainly no `Virtualization` in the [`pkgs.darwin.apple_sdk_11_0`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix), which makes sense as the framework wasn't yet introduced, so I think it's something we'd need to patch/introduce?
I think the way it works is the nix derivations just refer to/copy the libraries on your mac computer.

FYI I found a copy of `Virtualization.h` under `/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Virtualization.framework/Versions/A/Headers/Virtualization.h`.

My feeling at the moment is that a `lima-binary` package might be _considerably_ easier 😅
