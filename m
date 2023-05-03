From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_ryujinx_1.1.733_=E2=86=92_1.1.747?=
Date: Wed, 03 May 2023 21:56:35 +0000
Message-ID: <229755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229755
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: ryujinx
- Latest released version: 1.1.747

- Current version on the unstable channel: 1.1.743
- Current version on the stable/release channel: 1.1.327

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@IvarWithoutBones @06kellyjac

-----

Note for maintainers: Please tag this issue in your PR.

Finally, for anyone who stumbles upon this issues, and wants an overlay to get them to 1.1.747 without waiting for the package to be updated:
```
(final: prev: {
  ryujinx = prev.ryujinx.overrideAttrs (old: let oldConfigureHook = (builtins.head (builtins.filter (p: p.name == "dotnet-configure-hook") old.nativeBuildInputs)); in rec {
    pname = "ryujinx";
    version = "1.1.747";
    src = prev.fetchFromGitHub {
      owner = "Ryujinx";
      repo = "Ryujinx";
      sha256 = "sha256-GGr/SbnzRRdB1CpTMu3KKbO1MBwzR2/gfTPx95lczSo=";
      rev = "${version}";
    };
    testProjectFile = "src/" + old.testProjectFile; # Source was moved inside of src/ subdirectory
    nugetDeps = prev.mkNugetDeps {
      name = "${pname}-${version}";
      nugetDeps = (args:
      (builtins.filter (p:
          p.name != "System.IdentityModel.Tokens.Jwt.6.29.0.nupkg"
          && p.name != "Microsoft.IdentityModel.JsonWebTokens.6.29.0.nupkg"
          && p.name != "Microsoft.IdentityModel.Tokens.6.29.0.nupkg"
          && p.name != "Microsoft.IdentityModel.Logging.6.29.0.nupkg"
          && p.name != "Microsoft.IdentityModel.Abstractions.6.29.0.nupkg"
        ) (import old.nugetDeps args))
      ++ [
          (args.fetchNuGet { pname = "Microsoft.IdentityModel.JsonWebTokens"; version = "6.30.0"; sha256 = "sha256-n1pPDnp30tEY90NfvVKUIKJik+2NJZLWZs1TSmQ7i/Q="; })
          (args.fetchNuGet { pname = "Microsoft.IdentityModel.Tokens"; version = "6.30.0"; sha256 = "sha256-H8LpCuW8gVV3H1jYBS/Hr6+vzbnw2y+iqFPO9HnVEqI="; })
          (args.fetchNuGet { pname = "Microsoft.IdentityModel.Logging"; version = "6.30.0"; sha256 = "sha256-xNiZDcuKaXSIBW6x8p3Qz2lyLHT2CKfhuRbEvUWKaI0="; })
          (args.fetchNuGet { pname = "Microsoft.IdentityModel.Abstractions"; version = "6.30.0"; sha256 = "sha256-x3AirIVNzwaMPL9Mc2pDfNYYFpMXYWcjnVLk3gm8cHY="; })
          (args.fetchNuGet { pname = "System.IdentityModel.Tokens.Jwt"; version = "6.30.0"; sha256 = "sha256-MiijECyyI8QagGCMgvfVjxJjYo6FP9VgCOwLPEQfa6U="; })
        ]
      );
    };
    dotnet-sdk = prev.dotnetCorePackages.sdk_7_0;
    sdkDeps = prev.lib.lists.flatten [ dotnet-sdk.packages ];
    sdkSource = prev.mkNugetSource {
      name = "dotnet-sdk-${dotnet-sdk.version}-source";
      deps = sdkDeps;
    };
    dependenciesSource = prev.mkNugetSource {
      name = "${pname}-${version}-dependencies-source";
      description = "A Nuget source with the dependencies for ${pname}-${version}";
      deps = [ nugetDeps ];
    };
    nuget-source = prev.symlinkJoin {
      name = "${pname}-${version}-nuget-source";
      paths = [ dependenciesSource sdkSource ];
    };
    nativeBuildInputs = (builtins.filter (p: p.name != "dotnet-configure-hook") old.nativeBuildInputs) ++ [
      (oldConfigureHook.overrideAttrs (old: {
        nugetSource = nuget-source;
      }))
    ];
  });
})
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229755
