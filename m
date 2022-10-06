From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk_5: 5.0.403 -> 5.0.408
Date: Thu, 06 Oct 2022 20:54:30 +0000
Message-ID: <192258.c1270684593@nixpkgs.nixlore.dev>
In-Reply-To: <192258@nixpkgs.nixlore.dev>
References: <192258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192258#issuecomment-1270684593
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `roslyn` breaks with this PR, while it did build on [hydra](https://hydra.nixos.org/build/190855481) a few days ago.
> 
> ```
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking sources
> unpacking source archive /nix/store/8i235sfsbxkc18x4c52ksddsm882q0cw-source
> source root is source
> @nix { "action": "setPhase", "phase": "patchPhase" }
> patching sources
> @nix { "action": "setPhase", "phase": "configurePhase" }
> configuring
> no configure script, doing nothing
> @nix { "action": "setPhase", "phase": "buildPhase" }
> building
> Microsoft (R) Build Engine version 16.11.2+f32259642 for .NET
> Copyright (C) Microsoft Corporation. All rights reserved.
> 
>  Determining projects to restore...
> /build/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1100: Unable to resolve 'Microsoft.NETCore.App.>
> /build/source/src/Interactive/csi/csi.csproj : error NU1100: Unable to resolve 'Microsoft.NETCore.App.Host.linux-x64 (= 3.1.25)' for '.NETCoreApp,Version=v3.1'. [/build/>
>  Restored /build/source/src/Compilers/VisualBasic/Portable/Microsoft.CodeAnalysis.VisualBasic.vbproj (in 351 ms).
>  Failed to restore /build/source/src/Interactive/csi/csi.csproj (in 350 ms).
>  Restored /build/source/src/Compilers/Core/MSBuildTask/Microsoft.Build.Tasks.CodeAnalysis.csproj (in 363 ms).
>  Restored /build/source/src/Compilers/VisualBasic/vbc/vbc.csproj (in 350 ms).
>  Failed to restore /build/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj (in 350 ms).
>  Restored /build/source/src/Compilers/Server/VBCSCompiler/VBCSCompiler.csproj (in 350 ms).
>  Restored /build/source/src/Compilers/CSharp/Portable/Microsoft.CodeAnalysis.CSharp.csproj (in 350 ms).
>  Restored /build/source/src/Scripting/Core/Microsoft.CodeAnalysis.Scripting.csproj (in 350 ms).
>  Restored /build/source/src/Scripting/CSharp/Microsoft.CodeAnalysis.CSharp.Scripting.csproj (in 364 ms).
>  Restored /build/source/src/Compilers/CSharp/csc/csc.csproj (in 351 ms).
>  Restored /build/source/src/Compilers/Core/Portable/Microsoft.CodeAnalysis.csproj (in 351 ms).
>  Restored /build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Microsoft.Net.Compilers.Toolset.Package.csproj (in 350 ms).
> ```
> 
> `msbuild` depends on that package so it doesn't build either.

Should be fixed now
