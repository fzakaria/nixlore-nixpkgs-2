From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Fri, 30 Jul 2021 12:34:29 +0000
Message-ID: <126477.c889863025@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-889863025
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do have msbuild 16.8, but that doesn't seem to be sufficient.  `msbuild` in nixpkgs is the same thing that's used by `omnisharp-roslyn`, so I tried to build it:

```
➜  omnisharp-nix-issue git:(main) nix run nixpkgs.msbuild -c msbuild                                                                                                                                                                                                                               ~/src/omnisharp-nix-issue
Microsoft (R) Build Engine version 16.8.0-ci-21270-01 for Mono
Copyright (C) Microsoft Corporation. All rights reserved.

Build started 30/07/2021 09:31:45.
Project "/home/david/src/omnisharp-nix-issue/omnisharp-nix-issue.csproj" on node 1 (default targets).
/nix/store/h9rgjz3ybkh24cvdkb8364ddl0ak6v0n-msbuild-16.8+xamarinxplat.2020.07.30.15.02/lib/mono/msbuild/Current/bin/Microsoft.Common.CurrentVersion.targets(1194,5): error MSB3644: The reference assemblies for .NETFramework,Version=v5.0 were not found. To resolve this, install the Developer Pack (SDK/Targeting Pack) for this framework version or retarget your application. You can download .NET Framework Developer Packs at https://aka.ms/msbuild/developerpacks [/home/david/src/omnisharp-nix-issue/omnisharp-nix-issue.csproj]
```

I'm not sure about the reference assemblies.  We could try upgrading mono, but perhaps there's another way to acquire them?
