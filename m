From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: adding runtimeId to hooks for fsproj
Date: Thu, 10 Oct 2024 13:00:57 +0000
Message-ID: <248650.c2405031729@nixpkgs.nixlore.dev>
In-Reply-To: <248650@nixpkgs.nixlore.dev>
References: <248650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248650#issuecomment-2405031729
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

however, checking if the `projectFile` is not a `*.sln` would disallow one to use a folder with `*.sln` inside, which is valid way to build a solution in the dotnet cli 

For example 

```console
> tree -L 1 projects/restore-with-lock
projects/restore-with-lock
├── Cli
├── deps.nix
├── Directory.Build.props
├── flake.lock
├── flake.nix
├── LICENSE
├── README.md
├── restore-with-lock.sln
└── shell.nix

2 directories, 8 files
> dotnet build projects/restore-with-lock
MSBuild version 17.9.8+b34f75857 for .NET
  Determining projects to restore...
  All projects are up-to-date for restore.
  Cli -> /home/a/projects/restore-with-lock/Cli/bin/Debug/net8.0/Cli.dll

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:03.24
```
EDIT: (posted this comment before reading @corngood reply)
