From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] printrun: 1.6.0 -> 2.0.0rc5
Date: Sun, 23 Aug 2020 07:37:17 +0000
Message-ID: <90272.rc475185096@nixpkgs.nixlore.dev>
In-Reply-To: <90272.rc475079273@nixpkgs.nixlore.dev>
References: <90272@nixpkgs.nixlore.dev> <90272.rc475079273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90272#discussion_r475185096
X-GitHub-Login: lassulus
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

rebased against master I get the following error during build, which got be fixable?
```
builder for '/nix/store/w31k4nic20w6blb26236fdppswvfyij4-Printrun-2.0.0rc6.drv' failed with exit code 1; last 10 log lines:
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/Printrun-2.0.0rc6/dist /build/Printrun-2.0.0rc6
  Processing ./Printrun-2.0.0rc6-cp36-cp36m-linux_x86_64.whl
  Requirement already satisfied: numpy>=1.8.2 in /nix/store/lh7ffdflm8zsp3l9pncpcd35nq6krx78-python3.6-numpy-1.19.1/lib/python3.6/site-packages (from Printrun==2.0.0rc6) (1.19.1)
  Requirement already satisfied: psutil>=2.1 in /nix/store/ahz7qz4w759ji6a2zhwx0g4hm99lzg06-python3.6-psutil-5.7.2/lib/python3.6/site-packages (from Printrun==2.0.0rc6) (5.7.2)
  ERROR: Could not find a version that satisfies the requirement cairocffi (from Printrun==2.0.0rc6) (from versions: none)
  ERROR: No matching distribution found for cairocffi (from Printrun==2.0.0rc6)
  builder for '/nix/store/w31k4nic20w6blb26236fdppswvfyij4-Printrun-2.0.0rc6.drv' failed with exit code 1
```
