From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Thu, 10 Jun 2021 14:59:25 +0000
Message-ID: <126477.c858697216@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-858697216
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, in the PR you're also copying `${msbuild}/lib/mono/xbuild/Current` to the output which contains the missing `Microsoft.Common.props`. Unfortunately, if I do the same in my `installPhase` override, I still get the `NuGetFramework.get_Platform()` not found error.

I can't share the entire project. Perhaps the project's `shell.nix` might help (reduced to the relevant parts):
```nix
let sources = import ./nix/sources.nix;

in { pkgs ? import sources.nixpkgs { } }:

with pkgs;
with lib;

let
  dotnet-combined = with dotnetCorePackages; combinePackages [ sdk_5_0 ];
  dotnetRoot = "${dotnet-combined}";
  dotnetSdk = "${dotnet-combined}/sdk";
  dotnetBinary = "${dotnetRoot}/bin/dotnet";

in mkShell {
  name = "env";
  buildInputs = [ dotnet-combined ];

  shellHook = ''
    export DOTNET_ROOT=${escapeShellArg dotnetRoot}
    local dotnetBase=${escapeShellArg dotnetSdk}/$(${
      escapeShellArg dotnetBinary
    } --version)
    export MSBuildSdksPath=$dotnetBase/Sdks
    export MSBUILD_EXE_PATH=$dotnetBase/MSBuild.dll
  '';
}
```

I also tried disabling `UseLegacySdkResolver` and removing `MSBuildSdksPath` & `MSBUILD_EXE_PATH` and I still get the same `NuGetFramework.get_Platform()` error.
