From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Fri, 30 Jul 2021 13:26:36 +0000
Message-ID: <126477.c889892724@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-889892724
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought `MSBuildSdksPath` is used to find those reference assemblies but it doesn't seem to work, at least in my setup.

So, I tried passing my specific dotnet package to `omnisharp-roslyn` to see if it can find the assemblies that way:
```nix
  omnisharp-roslyn =
    pkgs.omnisharp-roslyn.override { dotnet-sdk = dotnet-combined; };
```
This seems to allow omnisharp to find the SDK assemblies, but now it complains about `Method not found: string NuGet.Frameworks.NuGetFramework.get_Platform()` again.
```
{"Event":"log","Body":{"LogLevel":"ERROR","Name":"OmniSharp.MSBuild.ProjectLoader","Message":"The \"ProcessFrameworkReferences\" task failed unexpectedly.\nSystem.MissingMethodException: Method not found: string N
uGet.Frameworks.NuGetFramework.get_Platform()\n  at Microsoft.NET.Build.Tasks.ProcessFrameworkReferences.<ExecuteCore>b__105_1 (Microsoft.NET.Build.Tasks.ProcessFrameworkReferences+KnownFrameworkReference kfr) [0x
00008] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at System.Linq.Enumerable+WhereEnumerableIterator`1[TSource].ToList () [0x0001b] in <9ba54d07696a449db4a4279fc05aa435>:0 \n  at System.Linq.Enumerable.ToList[TSou
rce] (System.Collections.Generic.IEnumerable`1[T] source) [0x0001f] in <9ba54d07696a449db4a4279fc05aa435>:0 \n  at Microsoft.NET.Build.Tasks.ProcessFrameworkReferences.ExecuteCore () [0x00063] in <c1a29c5daf134e4b
a6d73cbbae7974d1>:0 \n  at Microsoft.NET.Build.Tasks.TaskBase.Execute () [0x0002e] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at Microsoft.Build.BackEnd.TaskExecutionHost.Microsoft.Build.BackEnd.ITaskExecutionHos
t.Execute () [0x00029] in <f3272346bd8f4581a546074d6bb7075f>:0 \n  at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask (Microsoft.Build.BackEnd.ITaskExecutionHost taskExecutionHost, Microsoft.Build.Back
End.Logging.TaskLoggingContext taskLoggingContext, Microsoft.Build.BackEnd.TaskHost taskHost, Microsoft.Build.BackEnd.ItemBucket bucket, Microsoft.Build.BackEnd.TaskExecutionMode howToExecuteTask) [0x002b9] in <f3
272346bd8f4581a546074d6bb7075f>:0 "},"Seq":21,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"WARNING","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Failed to load project file '/home/felschr/dev/work/omnisharp-nix-issue/omnisharp-nix-issue.csproj'."},"Seq":22,"Typ
e":"event"}
{"Event":"MsBuildProjectDiagnostics","Body":{"FileName":"/home/felschr/dev/work/omnisharp-nix-issue/omnisharp-nix-issue.csproj","Warnings":[],"Errors":[{"LogLevel":"Error","FileName":"/nix/store/8qcd1d8lynh3b0a7z2
9xv5grfbm03slj-dotnet-core-combined/sdk/5.0.202/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets","Text":"The \"ProcessFrameworkReferences\" task failed unexpectedly.\nSystem.M
issingMethodException: Method not found: string NuGet.Frameworks.NuGetFramework.get_Platform()\n  at Microsoft.NET.Build.Tasks.ProcessFrameworkReferences.<ExecuteCore>b__105_1 (Microsoft.NET.Build.Tasks.ProcessFra
meworkReferences+KnownFrameworkReference kfr) [0x00008] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at System.Linq.Enumerable+WhereEnumerableIterator`1[TSource].ToList () [0x0001b] in <9ba54d07696a449db4a4279fc05a
a435>:0 \n  at System.Linq.Enumerable.ToList[TSource] (System.Collections.Generic.IEnumerable`1[T] source) [0x0001f] in <9ba54d07696a449db4a4279fc05aa435>:0 \n  at Microsoft.NET.Build.Tasks.ProcessFrameworkReferen
ces.ExecuteCore () [0x00063] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at Microsoft.NET.Build.Tasks.TaskBase.Execute () [0x0002e] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at Microsoft.Build.BackEnd.TaskExecut
ionHost.Microsoft.Build.BackEnd.ITaskExecutionHost.Execute () [0x00029] in <f3272346bd8f4581a546074d6bb7075f>:0 \n  at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask (Microsoft.Build.BackEnd.ITaskExec
utionHost taskExecutionHost, Microsoft.Build.BackEnd.Logging.TaskLoggingContext taskLoggingContext, Microsoft.Build.BackEnd.TaskHost taskHost, Microsoft.Build.BackEnd.ItemBucket bucket, Microsoft.Build.BackEnd.Tas
kExecutionMode howToExecuteTask) [0x002b9] in <f3272346bd8f4581a546074d6bb7075f>:0 ","StartLine":63,"StartColumn":5,"EndLine":0,"EndColumn":0}]},"Seq":23,"Type":"event"}
```
