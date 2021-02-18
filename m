From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 18 Feb 2021 18:11:09 +0000
Message-ID: <113244.rc578640853@nixpkgs.nixlore.dev>
In-Reply-To: <113244.r593509684@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.r593509684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r578640853
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/dispatch.nix b/pkgs/applications/version-management/sourcehut/dispatch.nix
> @@ -21,10 +21,9 @@ buildPythonPackage rec {
>  
>    preBuild = ''
>      export PKGVER=${version}
> +    export SRHT_PATH=${srht}/${python.sitePackages}/srht

Looks like you need to bring in python at the top for this.

```
    24|     export SRHT_PATH=${srht}/${python.sitePackages}/srht
      |                                ^
    25|   '';

undefined variable 'python'
```
