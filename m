From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp can't find libhostfxr.so
Date: Sun, 03 Apr 2022 14:21:46 +0000
Message-ID: <166543.c1086879637@nixpkgs.nixlore.dev>
In-Reply-To: <166543@nixpkgs.nixlore.dev>
References: <166543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166543#issuecomment-1086879637
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get another error now, though:
> 
> ```
> {"Event":"MsBuildProjectDiagnostics","Body":{"FileName":"/home/felschr/Project/Project.csproj","Warnings":[],"Errors":[{"LogLevel":"Error","FileName":"/nix/store/m9m9g151nhkvljxhb04f102y7a5a87wz
> -dotnet-sdk-6.0.201/sdk/6.0.201/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets","Text":"The \"ProcessFrameworkReferences\" task failed unexpectedly.\nSystem.IO.FileLoadException: Could not load file or assembly 'NuGet.Frameworks, Version=6.1.0.1
> 03, Culture=neutral, PublicKeyToken=31bf3856ad364e35'. Could not find or load a specific file. (0x80131621)\nFile name: 'NuGet.Frameworks, Version=6.1.0.103, Culture=neutral, PublicKeyToken=31bf3856ad364e35'\n ---> System.IO.FileLoadException: Could not load file or assembly 'NuGet.F
> rameworks, Version=6.1.0.103, Culture=neutral, PublicKeyToken=31bf3856ad364e35'.\n   at System.Runtime.Loader.AssemblyLoadContext.LoadFromPath(IntPtr ptrNativeAssemblyLoadContext, String ilPath, String niPath, ObjectHandleOnStack retAssembly)\n   at System.Runtime.Loader.AssemblyLoad
> Context.LoadFromAssemblyPath(String assemblyPath)\n   at Microsoft.Build.Shared.MSBuildLoadContext.Load(AssemblyName assemblyName)\n   at System.Runtime.Loader.AssemblyLoadContext.ResolveUsingLoad(AssemblyName assemblyName)\n   at System.Runtime.Loader.AssemblyLoadContext.Resolve(Int
> Ptr gchManagedAssemblyLoadContext, AssemblyName assemblyName)\n   at System.Linq.Enumerable.WhereEnumerableIterator`1.ToList()\n   at System.Linq.Enumerable.ToList[TSource](IEnumerable`1 source)\n   at Microsoft.NET.Build.Tasks.ProcessFrameworkReferences.ExecuteCore()\n   at Microsof
> t.NET.Build.Tasks.TaskBase.Execute()\n   at Microsoft.Build.BackEnd.TaskExecutionHost.Microsoft.Build.BackEnd.ITaskExecutionHost.Execute()\n   at Microsoft.Build.BackEnd.TaskBuilder.ExecuteInstantiatedTask(ITaskExecutionHost taskExecutionHost, TaskLoggingContext taskLoggingContext, T
> askHost taskHost, ItemBucket bucket, TaskExecutionMode howToExecuteTask)","StartLine":90,"StartColumn":5,"EndLine":0,"EndColumn":0}]},"Seq":27,"Type":"event"}
> ```
> 
> Possibly related: [OmniSharp/omnisharp-roslyn#2305](https://github.com/OmniSharp/omnisharp-roslyn/issues/2305) #164276

I got the same error. Is it caused by a version incompatibility? The latest version of the `omnisharp-roslyn` package in nixpkgs-unstable is 1.38.1, and the latest version of `dotnet-sdk` is `6.0.201`.

v1.38.2 of `omnisharp-roslyn` - https://github.com/OmniSharp/omnisharp-roslyn/releases/tag/v1.38.2 - mentions updating build tools to match dotnet 6.0.201. Does updating omnisharp or downgrading dotnet help this issue?
