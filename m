From: "oatberry" <oatberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET workloads fail to install
Date: Sat, 12 Apr 2025 14:01:15 +0000
Message-ID: <226107.c2798843017@nixpkgs.nixlore.dev>
In-Reply-To: <226107@nixpkgs.nixlore.dev>
References: <226107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226107#issuecomment-2798843017
X-GitHub-Login: oatberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that while using a single `dotnet_X.sdk` package allowed installation of workloads locally, using `dotnetCorePackages.combinePackages` didn't.

I submitted [a patch](https://github.com/NixOS/nixpkgs/pull/396181) to fix this and it appears to be in branch nixos-24.11 now, so this should now work using a devshell like so:

```nix
{ pkgs }:

let
  dotnet = (with pkgs.dotnetCorePackages; combinePackages [ dotnet_9.sdk dotnet_8.sdk ]);
in

pkgs.mkShell {
  packages = [ dotnet ];

  DOTNET_PATH = "${dotnet}/bin/dotnet";
  DOTNET_ROOT = "${dotnet}/share/dotnet";
}
```

being sure to use the `dotnet_X.sdk` packages. Hope this is useful!

```
$ tree -l $DOTNET_ROOT/metadata
/nix/store/dcb537vbbfs8q3i1gfrc077wm910jkcf-dotnet-wrapped-combined/share/dotnet/metadata
└── workloads
    ├── 8.0.100 -> /nix/store/2zggnpahim3f5g0jl984vd3z8g4wsc73-dotnet-sdk-wrapped-8.0.114/share/dotnet/metadata/workloads/8.0.100
    │   └── userlocal
    └── 9.0.100 -> /nix/store/x8pdk25r5g5lv402s3ks03wq4lkjdj14-dotnet-sdk-wrapped-9.0.104/share/dotnet/metadata/workloads/9.0.100
        └── userlocal
```
