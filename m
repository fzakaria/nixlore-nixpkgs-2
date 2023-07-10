From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Mon, 10 Jul 2023 16:06:18 +0000
Message-ID: <242666.c1629259552@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1629259552
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m replying with my perspective separately to keep it from biasing the OP. I would like to see a singular approach to overriding the SDK and a pattern that plays nicely with it. It seems to me that the SDK is analogous to the libc, and so should live as an attribute on the stdenv. When you need an SDK package, you should reference `stdenv.apple_sdk` in your derivation. This has two benefits:

* It makes overriding the SDK be a stdenv adapter. This should allow the SDK to be overriden for any stdenv without requiring it to provide a special, vendored stdenv as it does today.
* It plays nicely with `callPackage` and the [simple package paths][1] proposal because references to specific frameworks would be handled in the derivation.

For example, given an adapter might like:
```nix
overrideSDK = stdenv: new_sdk:
  let mkCC = cc:
    cc.override {
      bintools =s tdenv.cc.bintools.override { libc = new_sdk.Libsystem; };
      libc = new_sdk.Libsystem;
    };
  in
  (overrideCC stdenv (mkCC stdenv.cc)).override {
    extraBuildInputs = [ new_sdk.CF ];
    hostPlatform = stdenv.hostPlatform // {
      darwinSdkVersion = new_sdk.version;
    };
  } // {
    apple_sdk = new_sdk;
  };
```

Given the following derivation:

```nix
{ stdenv, zlib }:

stdenv.mkDerivation {
  name = "my-package";
  version = "1.0.0";
  buildInputs = [ zlib ]
    ++ lib.optionals stdenv.isDarwin (with stdenv.apple_sdk.frameworks; [ CoreFoundation ]);
}
```

There are two ways to use this. With an explicit `callPackage`:
```nix
my-package = callPackage ./path/to/my-package {
  stdenv = if stdenv.isDarwin then overrideSDK stdenv darwin.apple_sdk_13 else stdenv;
};
```

Auto-called inside the derivation:
```nix
{ stdenv, darwin, overrideSDK, zlib }:

let
  stdenv' = if stdenv.isDarwin then overrideSDK stdenv darwin.apple_sdk_latest else stdenv;
in
stdenv'.mkDerivation {
  pname = "my-package";
  buildInputs = [ zlib ]
    ++ lib.optionals stdenv'.isDarwin (with stdenv'.apple_sdk.frameworks; [ CoreFoundation ]);
  # etc
}
```

Which pattern is preferred should follow how different stdenv requirements are handled after the simple package paths RFC is implemented.

[1]: https://github.com/nixpkgs-architecture/rfcs/blob/master/rfcs/0140-simple-package-paths.md
