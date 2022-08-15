From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 23:10:16 +0000
Message-ID: <182409.c1215967650@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215967650
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output in VSCode itself is the following:
```
[info]: OmniSharp.Stdio.Host
        Starting OmniSharp on Unknown 0.0 (Unknown)
[info]: OmniSharp.Services.DotNetCliService
        Checking the 'DOTNET_ROOT' environment variable to find a .NET SDK
[info]: OmniSharp.Services.DotNetCliService
        Using the 'dotnet' on the PATH.
[info]: OmniSharp.Services.DotNetCliService
        DotNetPath set to dotnet
[info]: OmniSharp.MSBuild.Discovery.MSBuildLocator
        Located 3 MSBuild instance(s)
            1: .NET Core SDK 7.0.100 17.3.0 - "/nix/store/bh880k3n71s7qzz55hha866cvh44azhz-dotnet-sdk-7.0.100-preview.6.22352.1/sdk/7.0.100-preview.6.22352.1/"
            2: .NET Core SDK 7.0.100 17.3.0 - "/nix/store/x1njs82j5avj0in0jv6h09s3jgnj87ja-dotnet-core-combined/sdk/7.0.100-preview.6.22352.1/"
            3: .NET Core SDK 6.0.301 17.2.0 - "/nix/store/x1njs82j5avj0in0jv6h09s3jgnj87ja-dotnet-core-combined/sdk/6.0.301/"
[info]: OmniSharp.MSBuild.Discovery.MSBuildLocator
        Registered MSBuild instance: .NET Core SDK 7.0.100 17.3.0 - "/nix/store/bh880k3n71s7qzz55hha866cvh44azhz-dotnet-sdk-7.0.100-preview.6.22352.1/sdk/7.0.100-preview.6.22352.1/"
[info]: OmniSharp.WorkspaceInitializer
        Invoking Workspace Options Provider: OmniSharp.Roslyn.CSharp.Services.CSharpFormattingWorkspaceOptionsProvider, Order: 0
```
Outside of VSCode, it looks like this:
```
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Starting OmniSharp on Unknown 0.0 (Unknown)"},"Seq":1,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"Checking the 'DOTNET_ROOT' environment variable to find a .NET SDK"},"Seq":2,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"DotNetPath set to /nix/store/x1njs82j5avj0in0jv6h09s3jgnj87ja-dotnet-core-combined/dotnet"},"Seq":3,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.Discovery.MSBuildLocator","Message":"Located 3 MSBuild instance(s)\n            1: .NET Core SDK 7.0.100 17.3.0 - \"/nix/store/bh880k3n71s7qzz55hha866cvh44azhz-dotnet-sdk-7.0.100-preview.6.22352.1/sdk/7.0.100-preview.6.22352.1/\"\n            2: .NET Core SDK 7.0.100 17.3.0 - \"/nix/store/x1njs82j5avj0in0jv6h09s3jgnj87ja-dotnet-core-combined/sdk/7.0.100-preview.6.22352.1/\"\n            3: .NET Core SDK 6.0.301 17.2.0 - \"/nix/store/x1njs82j5avj0in0jv6h09s3jgnj87ja-dotnet-core-combined/sdk/6.0.301/\""},"Seq":4,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.Discovery.MSBuildLocator","Message":"Registered MSBuild instance: .NET Core SDK 7.0.100 17.3.0 - \"/nix/store/bh880k3n71s7qzz55hha866cvh44azhz-dotnet-sdk-7.0.100-preview.6.22352.1/sdk/7.0.100-preview.6.22352.1/\""},"Seq":5,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.WorkspaceInitializer","Message":"Invoking Workspace Options Provider: OmniSharp.Roslyn.CSharp.Services.CSharpFormattingWorkspaceOptionsProvider, Order: 0"},"Seq":6,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectSystem","Message":"No solution files found in '/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO'"},"Seq":7,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Queue project update for '/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/.tmp.TitDO.csproj'"},"Seq":8,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Script.ScriptProjectSystem","Message":"Detecting CSX files in '/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO'."},"Seq":9,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Script.ScriptProjectSystem","Message":"Did not find any CSX files"},"Seq":10,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.WorkspaceInitializer","Message":"Configuration finished."},"Seq":11,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Omnisharp server running using Stdio at location '/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO' on host -1."},"Seq":12,"Type":"event"}
{"Event":"started","Body":null,"Seq":13,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Loading project: /home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/.tmp.TitDO.csproj"},"Seq":14,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Successfully loaded project file '/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/.tmp.TitDO.csproj'."},"Seq":15,"Type":"event"}
{"Event":"MsBuildProjectDiagnostics","Body":{"FileName":"/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/.tmp.TitDO.csproj","Warnings":[],"Errors":[]},"Seq":16,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Adding project '/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/.tmp.TitDO.csproj'"},"Seq":17,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Update project: .tmp.TitDO"},"Seq":18,"Type":"event"}
{"Event":"ProjectConfiguration","Body":{"ProjectId":"fa7b849af33c293","SessionId":"-814323740","OutputKind":0,"ProjectCapabilities":["GenerateDocumentationFile","CSharp","Managed","ReferencesFolder","LanguageService","RelativePathDerivedDefaultNamespace","AssemblyReferences","COMReferences","ProjectReferences","SharedProjectReferences","OutputGroups","AllTargetOutputGroups","VisualStudioWellKnownOutputGroups","SingleFileGenerators","DeclaredSourceItems","UserSourceItems","CrossPlatformExecutable","SupportsHotReload","Pack"],"TargetFrameworks":["net7.0"],"SdkVersion":"-1552557637","References":["f9b57385e04dcef1","b04d1a92c03aa393","740a41f35e38e687","a650b002a55ee732","8bb25cdfa9f58d95","ca01f9c6c9519128","a7db6d4c13eb109a","4787ec450370cdc","faae3cd2329a5f23","b136c9057d0eac41","a4be57a67913d9f2","c2f7e51423366080","9221249557edf7da","ac08b9147e6c6cc1","fc8f31a851b2f1e","3d1fab7a1546aa70","75c42701c310d265","6eac5906d797823f","51b6b65db45d8317","977562ede61122d1","6f06be6c7dad3d57","782a823a2d8cd40","13bbf2cbcdb96469","a8b1d9f359d7b4f","8db448e27f0bad1b","5faa84ffcc646d16","3dd9e1e713ce28c1","bc70a3688f03b546","3e025539204a5d59","12bec27505c61c10","65e9cc7358ddee2e","7df5bfe00323a6a8","ce3f444652eead51","feebdde9a00fe94b","22d24df113118e04","6a8ada60e30e6abf","6001a9b860f7e43","e94e5ff7b2eb39a9","46b5412910b12f1a","eac4975c939bd705","a777367473e5f95c","f67433e0978efe89","d574426ce261f3cd","2620772be337bacb","ce4b86769789bfd2","afe098e2b8eb2364","4bca77302b767821","b42e3bf9c2caf9d","11d6a5981dd09f1d","2528657f041a0f71","1a4910e7928d2be4","385f6cb9a1a92341","8a6a053fd546c4b9","4bd5d70d9487a7","546da94a433dd46b","c8cd67501180cdb3","99380cc3f9cb0f62","2b71ac54faa4d900","6d26f5b6d581bb7a","e99748daf45287f7","88a79e3fbc9be5a5","baed534980001b3e","a094f278ebd28638","f02b6f1120327ed5","1fdb3be137e7c8ab","d8d06e6254ff9a8","7a37191fa2429c0","db2085d40be0c6b","732e2f41e1ec328f","cc0b8a0dc4b5cc17","b3ec78066692ce40","b633596fb5206911","b1c086ddba588d7f","3935c25fc587591d","1fe2caf02ff5116","d1e401c8e175f133","d795c4b069f42de2","28889d355be716fb","987004758afb653e","a93a13f245d3dbf5","c2c7e5dd6bcf2f46","f40e391e11837c28","1f1effdb4f95fef","4b3556ed143bb1a1","990c07b3a694f061","16f3b3c6aa66dbea","bbc2c7fb9307d0f8","cae96c695fa0a849","23af2e185bf7f884","10682f5180926917","531413e8ae8921e9","cbb2e2956b8bc5a1","693159958e045249","abb76040f918f212","2978ebe3fa017619","d753dc831058d377","5d5ab2fae13c7cd7","6f36e9e201c8abbc","2c2215284100c1bc","abef39459b5f8089","58b2ccb5d5268768","f4c238ed95a4c9e0","463559064b820a89","f46a5248555641f3","d9a0d90fcf36b125","f707ec8ff0716b6a","d31ae060adc0cf68","b740561cbe999190","6f6cd086b29443f","3e2b84419c2678fe","16aa5cd16608904e","88efed4970ce8fb","525af1cb4f8c1ef","82365a1d92723ea2","f9081118726c671d","1dc6ba4b51a92fe2","480fcc9a46d59829","96ae799a9cd65a64","1f0a5acc2009b69e","53da3fcaf9d4a664","762862983c40286f","7143cd55e6267a10","9c4f1e8060c475b4","5641b1bfbef8f076","c074fd9cba688aec","6b8a7cd56172fed1","5d25704a6a0be6ed","7de0d61ed8a595ec","85c2a8db5105888","ec2dac2bf194d54a","baae63d2bc6dd501","6e18d5f5513ced07","ecc917c3c9b5c475","3e60a289d38463fa","3297b865f846bd0a","34cfcce7d574a410","762c57508db7a1c2","81016cf6be9235ed","96f5a81e8df6f19c","bc2ea691e56496f8","5d957776a3bc8463","4fcdd50549f35f69","1613d6b76156e26a","609f5396c0534146","31be6951d8a1de6e","d373f3c4566c70c6","b42e1bda5a17dc0e","3017ef0c38e2d837","92e480fdaacc79e0","ffb314483a45fa40","3159cfd5553fa1b8","6a5eaa177b0b8d54","add48a46678bd09d","c70f2a1b237f229d","3beb376886d63c97","363b07840a344182","f638dfb632c7bb3e","4fc1e02f10ba6dcc","7f7e058ceeba44c4","76fdeb10eb04a251","c229c6a3986d545b"],"FileExtensions":["-1257278712"],"FileCounts":[4]},"Seq":19,"Type":"event"}
{"Event":"ProjectAdded","Body":{"MsBuildProject":{"ProjectGuid":"00000000-0000-0000-0000-000000000000","Path":"/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/.tmp.TitDO.csproj","AssemblyName":".tmp.TitDO","TargetPath":"/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/bin/Debug/net7.0/.tmp.TitDO.dll","TargetFramework":".NETCoreApp,Version=v7.0","SourceFiles":["/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/Program.cs","/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/obj/Debug/net7.0/.tmp.TitDO.GlobalUsings.g.cs","/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/obj/Debug/net7.0/.NETCoreApp,Version=v7.0.AssemblyAttributes.cs","/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/obj/Debug/net7.0/.tmp.TitDO.AssemblyInfo.cs"],"TargetFrameworks":[{"Name":".NETCoreApp","FriendlyName":".NETCoreApp","ShortName":"net7.0"}],"OutputPath":"bin\\Debug/net7.0/","IntermediateOutputPath":"obj/Debug/net7.0/","Configuration":"Debug","Platform":"AnyCPU","IsExe":true,"IsUnityProject":false}},"Seq":20,"Type":"event"}
{"Event":"ProjectChanged","Body":{"MsBuildProject":{"ProjectGuid":"00000000-0000-0000-0000-000000000000","Path":"/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/.tmp.TitDO.csproj","AssemblyName":".tmp.TitDO","TargetPath":"/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/bin/Debug/net7.0/.tmp.TitDO.dll","TargetFramework":".NETCoreApp,Version=v7.0","SourceFiles":["/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/Program.cs","/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/obj/Debug/net7.0/.tmp.TitDO.GlobalUsings.g.cs","/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/obj/Debug/net7.0/.NETCoreApp,Version=v7.0.AssemblyAttributes.cs","/home/ggg/Git/GGG-KILLER/nixpkgs/.tmp.TitDO/obj/Debug/net7.0/.tmp.TitDO.AssemblyInfo.cs"],"TargetFrameworks":[{"Name":".NETCoreApp","FriendlyName":".NETCoreApp","ShortName":"net7.0"}],"OutputPath":"bin\\Debug/net7.0/","IntermediateOutputPath":"obj/Debug/net7.0/","Configuration":"Debug","Platform":"AnyCPU","IsExe":true,"IsUnityProject":false}},"Seq":21,"Type":"event"}
```
I have no `global.json` and this is my `omnisharp.json`:
```json
{
    "sdk": {
        "IncludePrereleases": true
    }
}
```
And this is my `.csproj`:
```xml
<Project Sdk="Microsoft.NET.Sdk">

  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net7.0</TargetFramework>
    <RootNamespace>_tmp.TitDO</RootNamespace>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>

</Project>
```
Perhaps you might also need [my fix for `dotnetCorePackages.combinePackages`](https://github.com/GGG-KILLER/nixos-configs/blob/1e004225dc7a193a1e6103250cd9e173893ae2f8/common/overlays/dotnet-combine.nix)? (I need to open a PR for this fix)
