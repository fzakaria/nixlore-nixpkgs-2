From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Thu, 10 Jun 2021 14:01:14 +0000
Message-ID: <126477.c858648835@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-858648835
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried overriding the `installPhase` to copy `Microsoft.Common.props` from omnisharp to the output (since I couldn't find it in the output of `msbuild`):
```nix
    installPhase = ''
      mkdir -p $out/bin
      cd ..
      cp -r src $out/
      rm -r $out/src/.msbuild
      cp -r ${msbuild}/lib/mono/msbuild $out/src/.msbuild

      chmod -R u+w $out/src
      mv $out/src/.msbuild/Current/{bin,Bin}
      
      # this line is new:
      cp -r src/.msbuild/Current/Microsoft.Common.props $out/src/.msbuild/Current

      makeWrapper ${mono}/bin/mono $out/bin/omnisharp \
      --add-flags "$out/src/OmniSharp.exe"
    '';
```
I don't get the original error anymore, but now `omnisharp` fails with `Method not found: string NuGet.Frameworks.NuGetFramework.get_Platform()`:
```
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Loading project: /home/felschr/dev/work/project/Api/Api.csproj"},"Seq":216,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"ERROR","Name":"OmniSharp.MSBuild.ProjectLoader","Message":"The \"ProcessFrameworkReferences\" task failed unexpectedly.\nSystem.MissingMethodException: Method not found: string NuGet.Frameworks.NuGetFramework.get_Platform()\n  at Microsoft.NET.Build.Tasks.ProcessFrameworkReferences.<ExecuteCore>b__105_1 (Microsoft.NET.Build.Tasks.ProcessFrameworkReferences+KnownFrameworkReference kfr) [0x00008] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at System.Linq.Enumerable+WhereEnumerableIterator`1[TSource].ToList () [0x0001b] in <9ba54d07696a449db4a4279fc05aa435>:0 \n  at System.Linq.Enumerable.ToList[TSource] (System.Collections.Generic.IEnumerable`1[T] source) [0x0001f] in <9ba54d07696a449db4a4279fc05aa435>:0 \n  at Microsoft.NET.Build.Tasks.ProcessFrameworkReferences.ExecuteCore () [0x00063] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at Microsoft.NET.Build.Tasks.TaskBase.Execute () [0x0002e] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at Microsoft.Build.BackEnd.TaskExecutionHost.Microsoft.Build.BackEnd.ITaskExecutionHost.Execute () [0x00029] in <355f0eeef3fc4a388d46eeb88cc51b2b>:0 \n  at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask (Microsoft.Build.BackEnd.ITaskExecutionHost taskExecutionHost, Microsoft.Build.BackEnd.Logging.TaskLoggingContext taskLoggingContext, Microsoft.Build.BackEnd.TaskHost taskHost, Microsoft.Build.BackEnd.ItemBucket bucket, Microsoft.Build.BackEnd.TaskExecutionMode howToExecuteTask) [0x002b9] in <355f0eeef3fc4a388d46eeb88cc51b2b>:0 "},"Seq":217,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"WARNING","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Failed to load project file '/home/felschr/dev/work/project/Api/Api.csproj'."},"Seq":218,"Type":"event"}
{"Event":"MsBuildProjectDiagnostics","Body":{"FileName":"/home/felschr/dev/work/project/Api/Api.csproj","Warnings":[],"Errors":[{"LogLevel":"Error","FileName":"/nix/store/ycw6rph7kyff988mqk56qyf5q7qwidqc-dotnet-core-combined/sdk/5.0.202/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets","Text":"The \"ProcessFrameworkReferences\" task failed unexpectedly.\nSystem.MissingMethodException: Method not found: string NuGet.Frameworks.NuGetFramework.get_Platform()\n  at Microsoft.NET.Build.Tasks.ProcessFrameworkReferences.<ExecuteCore>b__105_1 (Microsoft.NET.Build.Tasks.ProcessFrameworkReferences+KnownFrameworkReference kfr) [0x00008] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at System.Linq.Enumerable+WhereEnumerableIterator`1[TSource].ToList () [0x0001b] in <9ba54d07696a449db4a4279fc05aa435>:0 \n  at System.Linq.Enumerable.ToList[TSource] (System.Collections.Generic.IEnumerable`1[T] source) [0x0001f] in <9ba54d07696a449db4a4279fc05aa435>:0 \n  at Microsoft.NET.Build.Tasks.ProcessFrameworkReferences.ExecuteCore () [0x00063] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at Microsoft.NET.Build.Tasks.TaskBase.Execute () [0x0002e] in <c1a29c5daf134e4ba6d73cbbae7974d1>:0 \n  at Microsoft.Build.BackEnd.TaskExecutionHost.Microsoft.Build.BackEnd.ITaskExecutionHost.Execute () [0x00029] in <355f0eeef3fc4a388d46eeb88cc51b2b>:0 \n  at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask (Microsoft.Build.BackEnd.ITaskExecutionHost taskExecutionHost, Microsoft.Build.BackEnd.Logging.TaskLoggingContext taskLoggingContext, Microsoft.Build.BackEnd.TaskHost taskHost, Microsoft.Build.BackEnd.ItemBucket bucket, Microsoft.Build.BackEnd.TaskExecutionMode howToExecuteTask) [0x002b9] in <355f0eeef3fc4a388d46eeb88cc51b2b>:0 ","StartLine":63,"StartColumn":5,"EndLine":0,"EndColumn":0}]},"Seq":219,"Type":"event"}
```
