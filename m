From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 20:50:27 +0000
Message-ID: <182409.c1215778280@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215778280
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I try to run it with DOTNET_ROOT set to sdk_7_0, and `dotnet` from sdk_7_0 in the path, I get:
> 
> ```
> {"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Starting OmniSharp on Unknown 0.0 (Unknown)"},"Seq":1,"Type":"event"}
> {"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"Checking the 'DOTNET_ROOT' environment variable to find a .NET SDK"},"Seq":2,"Type":"event"}
> {"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"DotNetPath set to /nix/store/bh880k3n71s7qzz55hha866cvh44azhz-dotnet-sdk-7.0.100-preview.6.22352.1/dotnet"},"Seq":3,"Type":"event"}
> {"Event":"log","Body":{"LogLevel":"ERROR","Name":"OmniSharp.MSBuild.Discovery.Providers.SdkInstanceProvider","Message":"OmniSharp requires the .NET 6 SDK or higher be installed. Please visit https://dotnet.microsoft.com/download/dotnet/6.0 to download the .NET SDK."},"Seq":4,"Type":"event"}
> {"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.Discovery.MSBuildLocator","Message":"Located 0 MSBuild instance(s)"},"Seq":5,"Type":"event"}
> Could not locate MSBuild instance to register with OmniSharp.
> ```
> 
> Any idea what's going on there?
> 
> I had to add `packages = x: [];` to your sdk_7_0 derivation for it to build. thinking

I think it might need DOTNET_ROOT set to `with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 ]` to work perhaps?

What I have for [my env](https://github.com/GGG-KILLER/nixos-configs/blob/1e004225dc7a193a1e6103250cd9e173893ae2f8/hosts/sora/users/ggg/default.nix#L8-L17) currently is the following:
```nix
 let
  dotnet-sdk = with pkgs.dotnetCorePackages;
    combinePackages [
      sdk_7_0
      sdk_6_0
      sdk_5_0
      sdk_3_1
    ];
  dotnetRoot = "${dotnet-sdk}";
  dotnetSdk = "${dotnet-sdk}/sdk";
  dotnetBinary = "${dotnetRoot}/bin/dotnet";
in {
  home-manager.users.ggg = {
    home.packages = with pkgs; [
      ...
      dotnet-sdk
      ...
    ];

    home.sessionVariables = {
      DOTNET_ROOT = dotnetRoot;
      MSBuildSdksPath = "${dotnetSdk}/$(${dotnetBinary} --version)/Sdks";
      MSBUILD_EXE_PATH = "${dotnetSdk}/$(${dotnetBinary} --version)/MSBuild.dll";
    };
  };
}
```
