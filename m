From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 22:56:11 +0000
Message-ID: <182409.c1215956341@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215956341
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
➜  tmp git:(omnisharp-roslyn) dotnet --list-sdks
6.0.400 [/nix/store/rvjgssbq5sa0s0nzsvas7ji5nq5cc7fs-dotnet-core-combined/sdk]
7.0.100-preview.6.22352.1 [/nix/store/rvjgssbq5sa0s0nzsvas7ji5nq5cc7fs-dotnet-core-combined/sdk]
➜  tmp git:(omnisharp-roslyn) dotnet build
Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu (or icu-libs) using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode+Settings..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.CultureInfo..cctor()
   at System.Globalization.CultureInfo.get_CurrentUICulture()
   at System.TimeZoneInfo.GetUtcStandardDisplayName()
   at System.TimeZoneInfo.CreateUtcTimeZone()
   at System.TimeZoneInfo..cctor()
   at System.DateTime.get_Now()
   at Microsoft.DotNet.Cli.Program.Main(System.String[])
[1]    453724 abort (core dumped)  dotnet build
➜  tmp git:(omnisharp-roslyn) OmniSharp
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Starting OmniSharp on Unknown 0.0 (Unknown)"},"Seq":1,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"Checking the 'DOTNET_ROOT' environment variable to find a .NET SDK"},"Seq":2,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"DotNetPath set to /nix/store/rvjgssbq5sa0s0nzsvas7ji5nq5cc7fs-dotnet-core-combined/dotnet"},"Seq":3,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.Discovery.MSBuildLocator","Message":"Located 1 MSBuild instance(s)\n            1: .NET Core SDK 6.0.400 17.3.0 - \"/nix/store/rvjgssbq5sa0s0nzsvas7ji5nq5cc7fs-dotnet-core-combined/sdk/6.0.400/\""},"Seq":4,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.Discovery.MSBuildLocator","Message":"Registered MSBuild instance: .NET Core SDK 6.0.400 17.3.0 - \"/nix/store/rvjgssbq5sa0s0nzsvas7ji5nq5cc7fs-dotnet-core-combined/sdk/6.0.400/\""},"Seq":5,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.WorkspaceInitializer","Message":"Invoking Workspace Options Provider: OmniSharp.Roslyn.CSharp.Services.CSharpFormattingWorkspaceOptionsProvider, Order: 0"},"Seq":6,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectSystem","Message":"No solution files found in '/home/david/src/nixpkgs/tmp'"},"Seq":7,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Queue project update for '/home/david/src/nixpkgs/tmp/tmp.csproj'"},"Seq":8,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Script.ScriptProjectSystem","Message":"Detecting CSX files in '/home/david/src/nixpkgs/tmp'."},"Seq":9,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Script.ScriptProjectSystem","Message":"Did not find any CSX files"},"Seq":10,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.WorkspaceInitializer","Message":"Configuration finished."},"Seq":11,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Omnisharp server running using Stdio at location '/home/david/src/nixpkgs/tmp' on host -1."},"Seq":12,"Type":"event"}
{"Event":"started","Body":null,"Seq":13,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Loading project: /home/david/src/nixpkgs/tmp/tmp.csproj"},"Seq":14,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Successfully loaded project file '/home/david/src/nixpkgs/tmp/tmp.csproj'."},"Seq":15,"Type":"event"}
{"Event":"MsBuildProjectDiagnostics","Body":{"FileName":"/home/david/src/nixpkgs/tmp/tmp.csproj","Warnings":[],"Errors":[]},"Seq":16,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Adding project '/home/david/src/nixpkgs/tmp/tmp.csproj'"},"Seq":17,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Update project: tmp"},"Seq":18,"Type":"event"}
{"Event":"ProjectConfiguration","Body":{"ProjectId":"7070da4f5c6e84cc","SessionId":"1414355","OutputKind":0,"ProjectCapabilities":["GenerateDocumentationFile","CSharp","Managed","ReferencesFolder","LanguageService","RelativePathDerivedDefaultNamespace","AssemblyReferences","COMReferences","ProjectReferences","SharedProjectReferences","OutputGroups","AllTargetOutputGroups","VisualStudioWellKnownOutputGroups","SingleFileGenerators","DeclaredSourceItems","UserSourceItems","CrossPlatformExecutable","SupportsHotReload","Pack"],"TargetFrameworks":["net7.0"],"SdkVersion":"-1552557637","References":[],"FileExtensions":["-1257278712"],"FileCounts":[4]},"Seq":19,"Type":"event"}
{"Event":"ProjectAdded","Body":{"MsBuildProject":{"ProjectGuid":"00000000-0000-0000-0000-000000000000","Path":"/home/david/src/nixpkgs/tmp/tmp.csproj","AssemblyName":"tmp","TargetPath":"/home/david/src/nixpkgs/tmp/bin/Debug/net7.0/tmp.dll","TargetFramework":".NETCoreApp,Version=v7.0","SourceFiles":["/home/david/src/nixpkgs/tmp/Program.cs","/home/david/src/nixpkgs/tmp/obj/Debug/net7.0/tmp.GlobalUsings.g.cs","/home/david/src/nixpkgs/tmp/obj/Debug/net7.0/.NETCoreApp,Version=v7.0.AssemblyAttributes.cs","/home/david/src/nixpkgs/tmp/obj/Debug/net7.0/tmp.AssemblyInfo.cs"],"TargetFrameworks":[{"Name":".NETCoreApp","FriendlyName":".NETCoreApp","ShortName":"net7.0"}],"OutputPath":"bin/Debug/net7.0/","IntermediateOutputPath":"obj/Debug/net7.0/","Configuration":"Debug","Platform":"AnyCPU","IsExe":true,"IsUnityProject":false}},"Seq":20,"Type":"event"}
{"Event":"ProjectChanged","Body":{"MsBuildProject":{"ProjectGuid":"00000000-0000-0000-0000-000000000000","Path":"/home/david/src/nixpkgs/tmp/tmp.csproj","AssemblyName":"tmp","TargetPath":"/home/david/src/nixpkgs/tmp/bin/Debug/net7.0/tmp.dll","TargetFramework":".NETCoreApp,Version=v7.0","SourceFiles":["/home/david/src/nixpkgs/tmp/Program.cs","/home/david/src/nixpkgs/tmp/obj/Debug/net7.0/tmp.GlobalUsings.g.cs","/home/david/src/nixpkgs/tmp/obj/Debug/net7.0/.NETCoreApp,Version=v7.0.AssemblyAttributes.cs","/home/david/src/nixpkgs/tmp/obj/Debug/net7.0/tmp.AssemblyInfo.cs"],"TargetFrameworks":[{"Name":".NETCoreApp","FriendlyName":".NETCoreApp","ShortName":"net7.0"}],"OutputPath":"bin/Debug/net7.0/","IntermediateOutputPath":"obj/Debug/net7.0/","Configuration":"Debug","Platform":"AnyCPU","IsExe":true,"IsUnityProject":false}},"Seq":21,"Type":"event"}
```
```
➜  tmp git:(omnisharp-roslyn) cat global.json
{
  "sdk": {
    "allowPrerelease": true,
    "version": "7.0.100-preview.6.22352.1"
  }
}
➜  tmp git:(omnisharp-roslyn) cat tmp.csproj
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net7.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>

</Project>
```
Something's still not right.  Maybe you could show what your log looks like when it finds sdk 7.
