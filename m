From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision-bin: 0.11.1 -> 0.12.0
Date: Wed, 23 Mar 2022 01:06:02 +0000
Message-ID: <165284.rc832750728@nixpkgs.nixlore.dev>
In-Reply-To: <165284.patch.a63a37ee49fe@nixpkgs.nixlore.dev>
References: <165284@nixpkgs.nixlore.dev> <165284.patch.a63a37ee49fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165284#discussion_r832750728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
> @@ -25,7 +26,7 @@ in buildPythonPackage {
>  
>    src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
>  
> -  disabled = !(isPy37 || isPy38 || isPy39);
> +  disabled = !(isPy37 || isPy38 || isPy39 || isPy310);

```suggestion
  disabled = pythonOlder "3.7 || pythonAtLeast "3.10";
```
