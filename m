From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.52 -> 1.19.55
Date: Thu, 29 Apr 2021 22:40:56 +0000
Message-ID: <120066.rc623448116@nixpkgs.nixlore.dev>
In-Reply-To: <120066.patch.b49d581af991@nixpkgs.nixlore.dev>
References: <120066@nixpkgs.nixlore.dev> <120066.patch.b49d581af991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120066#discussion_r623448116
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
> @@ -13,11 +13,11 @@
>  
>  buildPythonPackage rec {
>    pname = "botocore";
> -  version = "1.20.52"; # N.B: if you change this, change boto3 and awscli to a matching version
> +  version = "1.20.57"; # N.B: if you change this, change boto3 and awscli to a matching version

looks like awscli doesn't like this
```
builder for '/nix/store/sza90gqk2h0c6s0c6zjbnsf9zfb960c7-awscli-1.19.52.drv' failed with exit code 1; last 10 log lines:
  adding 'awscli-1.19.52.dist-info/top_level.txt'
  adding 'awscli-1.19.52.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/awscli-1.19.52/dist /build/awscli-1.19.52
  Processing ./awscli-1.19.52-py2.py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement botocore==1.20.52 (from awscli)
  ERROR: No matching distribution found for botocore==1.20.52
  ```
