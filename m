From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jackett: 0.19.138 -> 0.20.83
Date: Thu, 02 Dec 2021 20:35:50 +0000
Message-ID: <148326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148326
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: jackett

current version: 0.19.138
desired version: 0.20.83

###### Notify maintainers

maintainers:

###### Note for maintainers

From 0.19.x to 0.20.x, Jackett has upgraded from .NET 5 to .NET 6 so the following changes are required in `default.nix`:
```diff
@@ -19,8 +19,8 @@ buildDotnetModule rec {
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
   nugetDeps = ./deps.nix;
 
-  dotnetInstallFlags = [ "-p:TargetFramework=net5.0" ];
-  dotnet-runtime = dotnetCorePackages.aspnetcore_5_0;
+  dotnetInstallFlags = [ "-p:TargetFramework=net6.0" ];
+  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
 
   runtimeDeps = [ openssl ];
```
I was planning to do it myself, but `nix-shell maintainers/scripts/update.nix --argstr package jackett` has been running for 72 hours and no signs of finishing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148326
