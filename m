From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: add DarwinTools to buildInputs on darwin
Date: Wed, 01 Dec 2021 11:31:23 +0000
Message-ID: <148087.c983550340@nixpkgs.nixlore.dev>
In-Reply-To: <148087@nixpkgs.nixlore.dev>
References: <148087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148087#issuecomment-983550340
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you update the way the Darwin inputs are done? New derivations switched from:

```nix
{ darwin
}:

# ...

  buildInputs = [ ... ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
    Carbon
    Cocoa
    # ...
  ]);
```

to:

```nix
{ Carbon
, Cocoa
# ...
}:

# ...

  buildInputs = [ ... ] ++ lib.optionals stdenv.isDarwin [
    Carbon
    Cocoa
    # ...
  ];
```

\+ in `all-packages.nix`:

```nix
  plan9port = callPackage ../tools/system/plan9port {
    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa ...;
    inherit (darwin) DarwinTools;
  };
```
