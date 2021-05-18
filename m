From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet-sdk: "Permission denied to modify the '/nix/store/*-dotnet-sdk-2.1.810/sdk/NuGetFallbackFolder' folder."
Date: Tue, 18 May 2021 03:06:55 +0000
Message-ID: <123444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123444
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running `dotnet fsi`, it always throws up a warning:
```
[nix-shell:~]$ dotnet fsi

Permission denied to modify the '/nix/store/4kya87xwmj81xbpf70inpmyjjhp3bww1-dotnet-sdk-2.1.810/sdk/NuGetFallbackFolder' folder.

Here are some options to fix this error:
----------------------------------------
1. Re-run this command with elevated access.
2. Disabled the first run experience by setting the environment variable DOTNET_SKIP_FIRST_TIME_EXPERIENCE to true.
3. Copy the .NET Core SDK to a non-protected location and use it from there.
    

Microsoft (R) F# Interactive version 10.4.0 for F# 4.6
Copyright (c) Microsoft Corporation. All Rights Reserved.

For help type #help;;

> 
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p dotnet-sdk`
2. `dotnet fsi`

**Expected behavior**
Could add the `DOTNET_SKIP_FIRST_TIME_EXPERIENCE` env var to avoid this?

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-73-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(skainswo): `"home-manager, nixgl, nixpkgs-21.05pre289536.c58b97674b1"`
 - nixpkgs: `/home/skainswo/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dotnet-sdk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123444
