From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bacpypes: 0.18.1 -> 0.18.4
Date: Sat, 22 May 2021 02:23:30 +0000
Message-ID: <123953.rc637340924@nixpkgs.nixlore.dev>
In-Reply-To: <123953.patch.7c867b19698b@nixpkgs.nixlore.dev>
References: <123953@nixpkgs.nixlore.dev> <123953.patch.7c867b19698b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123953#discussion_r637340924
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bacpypes/default.nix b/pkgs/development/python-modules/bacpypes/default.nix
> @@ -1,15 +1,16 @@
> [...]
> -, wheel, pytestCheckHook, pytestrunner }:
> +, wheel, pytestCheckHook, pytestrunner, pythonAtLeast }:
>  
>  buildPythonPackage rec {
> -  version = "0.18.1";
> +  version = "0.18.4";
>    pname = "bacpypes";
> +  disabled = pythonAtLeast "3.9";

https://github.com/JoelBender/bacpypes/blob/0.18.4/setup.py#L13-L26
