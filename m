From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovmfvartool: use as a python package
Date: Fri, 09 Sep 2022 16:19:14 +0000
Message-ID: <189869.rc967251379@nixpkgs.nixlore.dev>
In-Reply-To: <189869.patch.448c978c5eba@nixpkgs.nixlore.dev>
References: <189869@nixpkgs.nixlore.dev> <189869.patch.448c978c5eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189869#discussion_r967251379
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23280,8 +23280,6 @@ with pkgs;
>      tpmSupport = true;
>    };
>  
> -  ovmfvartool = callPackage ../applications/virtualization/ovmfvartool { };

We probably want to keep this, to not break some people using it as an application

```
  ovmfvartool = with python3.pkgs; toPythonApplication ovmfvartool;
```
