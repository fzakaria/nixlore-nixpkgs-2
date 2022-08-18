From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Thu, 18 Aug 2022 06:42:51 +0000
Message-ID: <181512.c1219096986@nixpkgs.nixlore.dev>
In-Reply-To: <181512@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#issuecomment-1219096986
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that `omnisharp-rosyln` also does not work on master:
> 
> ```shell
> ~ > nix run nixpkgs\#omnisharp-roslyn
> Could not locate MSBuild instance to register with OmniSharp.
> {"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Starting OmniSharp on Unknown 0.0 (Unknown)"},"Seq":1,"Type":"event"}
> {"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"Checking the 'DOTNET_ROOT' environment variable to find a .NET SDK"},"Seq":2,"Type":"event"}
> {"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"DotNetPath set to /nix/store/18xq472q541pf1pgskl7naxpamr9qdfw-dotnet-runtime-6.0.6/dotnet"},"Seq":3,"Type":"event"}
> {"Event":"log","Body":{"LogLevel":"ERROR","Name":"OmniSharp.MSBuild.Discovery.Providers.MicrosoftBuildLocatorInstanceProvider","Message":"OmniSharp requires the .NET 6 SDK be installed. Please visit https://dotnet.microsoft.com/download/dotnet/6.0 to download the .NET SDK."},"Seq":4,"Type":"event"}
> {"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.Discovery.MSBuildLocator","Message":"Located 0 MSBuild instance(s)"},"Seq":5,"Type":"event"}
> ```
> 
> It now fails to compile instead:
> 
> ```shell
> ~ > nix log /nix/store/jbjs68mhvamsgqwda81ygkvll9i26cdl-omnisharp-roslyn-1.38.2.drv
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking sources
> unpacking source archive /nix/store/kw2m5rpnaxkdj3nd632sf38yc1bqgkrg-source
> source root is source
> @nix { "action": "setPhase", "phase": "patchPhase" }
> patching sources
> @nix { "action": "setPhase", "phase": "configurePhase" }
> configuring
> Executing dotnetConfigureHook
>   Determining projects to restore...
> /build/source/src/OmniSharp.Roslyn/OmniSharp.Roslyn.csproj : error NU1504: Duplicate 'PackageReference' items found. Remove the duplicate items or use the Update functio>
> ```
> 
> Seeing how this isnt a regression I think that should be fixed in another PR.

Looks like https://github.com/NixOS/nixpkgs/pull/182409 fixed the issue ;)
