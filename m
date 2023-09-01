From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Fri, 01 Sep 2023 04:04:29 +0000
Message-ID: <242666.c1702125121@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1702125121
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To provide an example of what I mean, ideally the `callPackage` for MoltenVK would change from:
```nix
  moltenvk = pkgs.darwin.apple_sdk_11_0.callPackage ../os-specific/darwin/moltenvk {
    inherit (apple_sdk_11_0.frameworks) AppKit Foundation Metal QuartzCore;
    inherit (apple_sdk_11_0) MacOSX-SDK Libsystem;
    inherit (pkgs.darwin) cctools sigtool;
  };
```
To something like this:
```nix
  moltenvk = callPackage ../os-specific/darwin/moltenvk {
    stdenv = overrideAppleSDK stdenv apple_sdk_latest;
  };
```
Inside the derivation, it would access the frameworks in some way. That pattern is what needs to be established. Is that `darwin.apple_sdk` which maps to the latest one via some magic? Is that `stdenv.apple_sdk`? Some other approach?
