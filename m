From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Fri, 29 Jul 2022 23:25:42 +0000
Message-ID: <182409.c1200030089@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1200030089
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ok so @mdarocha I've realized that the way we build this breaks .NET 7 compatibility so I'll be changing it to download the zip from releases if that's ok with you
> 
> Hmm, I would consider going from a source build to a zip release a regression. It would be better if we figure out the problem with the build.
> 
> Is it due to building it with .NET 6? If so, I would prefer blocking this update until .NET 7 releases, or just merging this update without .NET 7 support, at least until we have this version in nixpkgs. This would probably make this PR dependant on this PR: #169371

I'm not sure if it is because of .NET 7 exactly, I'm still troubleshooting on that front.

I'm checking the source of the cake build scripts as well as checking if there's a way we can't use cake to build the project as well since there are many cake based build projects I think it'd be worthwhile implementing support for it in nixpkgs.

Another issue I've found is that .NET 6 and earlier hardcode `/lib64/ld-linux-x86-64.so.2` as the interpreter in the binaries it compiles which results in the `OmniSharp` binary not working (.NET 7 fixes this by grabbing the interpreter and rpath from the `dotnet` binary).
That would require a fix in `buildDotnetModule` to ensure the correct interpreter and rpath are set.

Update:
Checking the build logs, I have found the following build args:
```
/home/runner/work/omnisharp-roslyn/omnisharp-roslyn/.dotnet/sdk/7.0.100-preview.4.22252.9/MSBuild.dll \
  -maxcpucount \
  -verbosity:m \
  /property:configuration=Release \
  /property:PackageVersion=0.0.1-local \
  /property:AssemblyVersion=0.0.1.0 \
  /property:FileVersion=0.0.1.0 \
  /property:InformationalVersion=0.0.1-local \
  /property:RuntimeFrameworkVersion=6.0.0-preview.7.21317.1 \
  /property:RollForward=LatestMajor \
  /fileLogger \
  /fileloggerparameters:ShowTimestamp;LogFile=/home/runner/work/omnisharp-roslyn/omnisharp-roslyn/artifacts/logs/OmniSharp-build.log \
  OmniSharp.sln \
  /restore \
  /bl:/home/runner/work/omnisharp-roslyn/omnisharp-roslyn/artifacts/logs/OmniSharp-build.binlog;ProjectImports=Embed \
  /v:minimal \
  -distributedlogger:Microsoft.DotNet.Tools.MSBuild.MSBuildLogger,/home/runner/work/omnisharp-roslyn/omnisharp-roslyn/.dotnet/sdk/7.0.100-preview.4.22252.9/dotnet.dll*Microsoft.DotNet.Tools.MSBuild.MSBuildForwardingLogger,/home/runner/work/omnisharp-roslyn/omnisharp-roslyn/.dotnet/sdk/7.0.100-preview.4.22252.9/dotnet.dll
```
The entire log has over 4 million lines but it seems like this line should be enough for us. I'll be testing the compilation with the missing flags.
