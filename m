From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk_5: 5.0.403 -> 5.0.408
Date: Sat, 29 Oct 2022 12:53:51 +0000
Message-ID: <192258.c1295828469@nixpkgs.nixlore.dev>
In-Reply-To: <192258@nixpkgs.nixlore.dev>
References: <192258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192258#issuecomment-1295828469
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From https://logs.nix.ci/?key=nixos/nixpkgs.192258&attempt_id=9d61e7eb-ee28-4827-a3d4-581dc9abb18a:
> 
> ```
> /build/source/src/Tools/Source/CompilerGeneratorTools/Source/CSharpSyntaxGenerator/CSharpSyntaxGenerator.csproj : error NU1100: Unable to resolve 'Microsoft.NETCore.App.Host.linux-arm64 (= 3.1.25)' for '.NETCoreApp,Version=v3.1'. [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Microsoft.Net.Compilers.Toolset.Package.csproj]
> /build/source/src/Interactive/csi/csi.csproj : error NU1100: Unable to resolve 'Microsoft.NETCore.App.Host.linux-arm64 (= 3.1.25)' for '.NETCoreApp,Version=v3.1'. [/build/source/src/NuGet/Microsoft.Net.Compilers.Toolset/Microsoft.Net.Compilers.Toolset.Package.csproj]
>   Restored /build/source/src/Compilers/VisualBasic/Portable/Microsoft.CodeAnalysis.VisualBasic.vbproj (in 567 ms).
> ```
> 
> not sure why it tries to find aarch64-linux runtime for dotnet 3.1

Yeah, there was a problem when regenerating dependencies. Let's hope someone ports roslyn soon to `buildDotnetModule` (https://github.com/NixOS/nixpkgs/issues/146257), which has a lot better dependency generation script.
