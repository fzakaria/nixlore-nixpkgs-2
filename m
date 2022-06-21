From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn-mono: init at 1.37.17
Date: Tue, 21 Jun 2022 00:55:42 +0000
Message-ID: <177962.c1161009959@nixpkgs.nixlore.dev>
In-Reply-To: <177962@nixpkgs.nixlore.dev>
References: <177962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177962#issuecomment-1161009959
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm definitely using the omnisharp from nixpkgs. @elizagamedev could you possibly share a simple unity project which shows this error, along with generated solution/project files, and the full omnisharp log when you run it from nix-shell?

I actually realized that because I use flakes, I forgot to actually run `nix-channel --update` for a long time before running my `nix-shell` invocations in my previous comments, and so the errors and issues I'm encountering now are not 100% the same. So I did some proper digging. I am using:

- Unity version 2022.1.5f1
- NixOS 22.05 + Flakes
- `nix-channel` tracking nixos-22.05
- Ran `nix-channel --update` beforehand
- So that I could run omnisharp on the CLI and in eglot with consistent configuration, I used a shell.nix file with direnv:
```nix
{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    omnisharp-roslyn
    mono6
  ];
}
```
To generate this test project, I did the following:

- Configured Unity's external editor to point to an executable called `code` which just does `exec "$@"`. This of course is done to convince Unity that it should generate a solution and project file unconditionally.
- Created a blank new project using the built-in 2D project template.
- Initialized an empty git repo in the project root so that eglot could detect the project root properly.
- Created a new behavior script with Create->C# Script, then double-clicked this file to ensure the solution/project files were generated.

Here is the full log:
```
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Starting OmniSharp on Unknown 0.0 (Unknown)"},"Seq":1,"Type":"event"}{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"Checking the 'DOTNET_ROOT' environment variable to find a .NET SDK"},"Seq":2,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Services.DotNetCliService","Message":"DotNetPath set to /nix/store/ffza8aqvhv051lba17ab36l1xqhak5h6-dotnet-sdk-6.0.300/dotnet"},"Seq":3,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.Discovery.MSBuildLocator","Message":"Located 1 MSBuild instance(s)\n            1: .NET Core SDK 6.0.300 17.2.0 - \"/nix/store/ffza8aqvhv051lba17ab36l1xqhak5h6-dotnet-sdk-6.0.300/sdk/6.0.300/\""},"Seq":4,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.Discovery.MSBuildLocator","Message":"Registered MSBuild instance: .NET Core SDK 6.0.300 17.2.0 - \"/nix/store/ffza8aqvhv051lba17ab36l1xqhak5h6-dotnet-sdk-6.0.300/sdk/6.0.300/\""},"Seq":5,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.WorkspaceInitializer","Message":"Invoking Workspace Options Provider: OmniSharp.Roslyn.CSharp.Services.CSharpFormattingWorkspaceOptionsProvider, Order: 0"},"Seq":6,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectSystem","Message":"Detecting projects in '/home/eliza/Git/BrokenOmnisharpDemo/BrokenOmnisharpDemo.sln'."},"Seq":7,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Queue project update for '/home/eliza/Git/BrokenOmnisharpDemo/Assembly-CSharp.csproj'"},"Seq":8,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Script.ScriptProjectSystem","Message":"Detecting CSX files in '/home/eliza/Git/BrokenOmnisharpDemo'."},"Seq":9,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Script.ScriptProjectSystem","Message":"Did not find any CSX files"},"Seq":10,"Type":"event"}{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.WorkspaceInitializer","Message":"Configuration finished."},"Seq":11,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.Stdio.Host","Message":"Omnisharp server running using Stdio at location '/home/eliza/Git/BrokenOmnisharpDemo' on host -1."},"Seq":12,"Type":"event"}
{"Event":"started","Body":null,"Seq":13,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"INFORMATION","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Loading project: /home/eliza/Git/BrokenOmnisharpDemo/Assembly-CSharp.csproj"},"Seq":14,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"ERROR","Name":"OmniSharp.MSBuild.ProjectLoader","Message":"This project targets .NET version that requires reference assemblies that do not ship with OmniSharp out of the box (e.g. .NET Framework). The most common solution is to make sure Mono is installed on your machine (https://mono-project.com/download/) and that OmniSharp is started with that Mono installation (e.g. \"omnisharp.useGlobalMono\":\"always\" in C# Extension for VS Code)."},"Seq":15,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"WARNING","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Failed to load project file '/home/eliza/Git/BrokenOmnisharpDemo/Assembly-CSharp.csproj'."},"Seq":16,"Type":"event"}
{"Event":"MsBuildProjectDiagnostics","Body":{"FileName":"/home/eliza/Git/BrokenOmnisharpDemo/Assembly-CSharp.csproj","Warnings":[],"Errors":[{"LogLevel":"Error","FileName":"/nix/store/ffza8aqvhv051lba17ab36l1xqhak5h6-dotnet-sdk-6.0.300/sdk/6.0.300/Microsoft.Common.CurrentVersion.targets","Text":"This project targets .NET version that requires reference assemblies that do not ship with OmniSharp out of the box (e.g. .NET Framework). The most common solution is to make sure Mono is installed on your machine (https://mono-project.com/download/) and that OmniSharp is started with that Mono installation (e.g. \"omnisharp.useGlobalMono\":\"always\" in C# Extension for VS Code).","StartLine":1221,"StartColumn":5,"EndLine":0,"EndColumn":0}]},"Seq":17,"Type":"event"}
{"Event":"log","Body":{"LogLevel":"ERROR","Name":"OmniSharp.MSBuild.ProjectManager","Message":"Attempted to update project that is not loaded: /home/eliza/Git/BrokenOmnisharpDemo/Assembly-CSharp.csproj"},"Seq":18,"Type":"event"}
```
As you can see, there are a lot of errors about the .NET target, with a recommendation to use the "global mono" if you're using VS Code. I recall having issues with this when I used lsp-mode in emacs, since lsp-mode would automatically download a "non-global mono" version of omnisharp which didn't work with Unity projects unless you messed around with some environment variables.

So, I referred back to a blog post I wrote about this subject [from before I was using NixOS](https://eliza.sh/2021-06-01-using-unity-editor-with-emacs.html), and set the `FrameworkPathOverride` environment variable in shell.nix.
```nix
{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    omnisharp-roslyn
    mono6
  ];

  shellHook = ''
    export FrameworkPathOverride="${pkgs.mono6}/lib/mono/4.5"
  '';
}
```
And... it fucking works perfectly. 😒

So it seems like the mono version of omnisharp worked out of the box for me in Emacs for a long while, but the switch to the non-mono version brought up this edge-case which completely broke it. Now I'm wondering why this wasn't an issue for you and if there's any way to change the omnisharp or mono package so that this really awful hack isn't necessary. Maybe it's because I don't have mono6 installed in my `home.packages` or my `environment.systemPackages`?

In conclusion: I am so, so tired of dealing with C# and .NET. 🫤
