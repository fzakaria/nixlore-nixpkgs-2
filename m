From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] printrun: 1.6.0 -> 2.0.0rc5
Date: Sun, 23 Aug 2020 06:08:54 +0000
Message-ID: <90272.rc475176072@nixpkgs.nixlore.dev>
In-Reply-To: <90272.rc475079273@nixpkgs.nixlore.dev>
References: <90272@nixpkgs.nixlore.dev> <90272.rc475079273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90272#discussion_r475176072
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/printrun/default.nix b/pkgs/applications/misc/printrun/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, python27Packages, fetchFromGitHub }:
> +{ stdenv, python36Packages, fetchFromGitHub }:
>  
> -python27Packages.buildPythonApplication rec {
> -  name = "printrun-20150310";
> +python36Packages.buildPythonApplication rec {
> +  name = "printrun";

https://github.com/kliment/Printrun/releases
The 2.0.0rc5 release is over 2 years old which is why I pointed to a recent commit instead. 

2.0.0rc6 was released just 20 days ago but it includes https://github.com/kliment/Printrun/commit/f16b24d8a0939d1597f05c41f5823eef5207bb3e which breaks the build:
```
Executing pipInstallPhase
/build/Printrun-2.0.0rc6/dist /build/Printrun-2.0.0rc6
Processing ./Printrun-2.0.0rc6-cp36-cp36m-linux_x86_64.whl
ERROR: Could not find a version that satisfies the requirement dbus-python>=1.2.0; sys_platform == "linux" (from Printrun==2.0.0rc6) (from versions: none)
ERROR: No matching distribution found for dbus-python>=1.2.0; sys_platform == "linux" (from Printrun==2.0.0rc6)
builder for '/nix/store/vz56hcsmbs4jfic9ccldlaxvbklxprn0-Printrun-2.0.0rc6.drv' failed with exit code 1
error: build of '/nix/store/vz56hcsmbs4jfic9ccldlaxvbklxprn0-Printrun-2.0.0rc6.drv' failed
```

Not sure what's going on, maybe it needs dbus-python as a wheel?
