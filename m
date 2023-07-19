From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Wed, 19 Jul 2023 05:05:48 +0000
Message-ID: <242666.c1641415487@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1641415487
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think SDKs and platforms are strongly related, is there some way how we can align the darwin sdks with the concept of nix platforms? For example the platforms in `lib/systems/examples.nix` have attributes such as `sdkVer = "14.3"; xcodeVer = "12.3"; xcodePlatform = "iPhoneSimulator";`, but I think they're only used when cross compiling. Can we use the same pattern to configure the regular non-cross compile flows as well?

Would it be possible to mix packages from different platforms under that scheme?

> We might need to represent the distinction between the host and target platform: if I understand the MoltenVK case correctly for example, the host platform needs the latest SDK, but the target platform can be as low as `10.11`.

What would that look like in a derivation? Something like this?

```nix
let
  stdenv' = stdenv.override {
    targetPlatform = stdenv.targetPlatform // { darwinMinVersion = "13.3"; };
    hostPlatform = stdenv.hostPlatform // { darwinMinVersion = "10.11"; };
  };
in
stdenv.mkDerivation {
 depsBuildTarget = [ /* ??? */ ];
  /* MoltenVK stuff */
}
```
