From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Sun, 15 Jan 2023 14:37:54 +0000
Message-ID: <204303.c1383167261@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1383167261
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea I've had here would be to consequently use `callPackage` wrappers. This is already being done to some degree by i.e. the QT packages but I see no reason why we couldn't expand this pattern to Darwin packages, xorg packages and everything else:

```Nix
  bar = callPackage ../foo/bar {
    inherit (darwin.apple_sdk.frameworks) AppKit;
  };
```

->

```Nix
  bar = darwin.apple_sdk.callPackage ../foo/bar { };
```

The example package here would reference AppKit in its args and `darwin.callPackage` would do `callPackage` but add the (properly spliced) darwin frameworks.

We could generalise this callPackage wrapper creation to allow for ad-hoc building of custom wrappers for more complicated packages which depend on multiple package sets:

```Nix
  bar = callPackageWith [ darwin.apple_sdk.frameworks xorg ] ../foo/bar { };
```

and then the derivation could reference both Darwin frameworks and xorg packages in its args.

What do you think?
