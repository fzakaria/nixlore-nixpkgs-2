From: "SDAChess" <SDAChess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot execute dotnet generated binary files on NixOS
Date: Wed, 30 Mar 2022 20:32:39 +0000
Message-ID: <166467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166467
X-GitHub-Login: SDAChess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to execute dotnet generated binaries, the dotnet linker fails to find the root of the dotnet installation (DOTNET_ROOT).

### Steps To Reproduce

Create the following files:
Test.csproj
```xml
<Project Sdk="Microsoft.NET.Sdk">

    <PropertyGroup>
            <OutputType>Exe</OutputType>
            <TargetFramework>net5.0</TargetFramework>
    </PropertyGroup>

</Project>
```
Program.cs
```csharp
using System;

class TestClass
{
    static void Main(string[] args)
    {
        Console.WriteLine(args.Length);
    }
}
```
Execute ```dotnet build``` to compile the "project".

Executing ``dotnet run`` works fine but ``./bin/Debug/net5.0/Test`` crashes with the following error:
```
A fatal error occurred. The required library libhostfxr.so could not be found.
If this is a self-contained application, that library should exist in [/tmp/test/bin/Debug/net5.0/].
If this is a framework-dependent application, install the runtime in the global location [/usr/share/dotnet] or use the DOTNET_ROOT environment variable to specify the runtime location or register the runtime location in [/etc/dotnet/install_location].

The .NET runtime can be found at:
  - https://aka.ms/dotnet-core-applaunch?missing_runtime=true&arch=x64&rid=nixos.21.11-x64&apphost_version=5.0.12
```
Setting the ``DOTNET_ROOT`` environment variable to the path given by ``whereis dotnet`` fixes the issue.

### Additional context
I tested this on ``dotnet-sdk_5`` and ``dotnet-sdk_6`` packages and both have the same issue.

### Notify maintainers

Hello, @kuznero :wave:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166467
