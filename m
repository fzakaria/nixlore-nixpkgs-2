From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Python: change bootstrapping.
Date: Sat, 28 Oct 2023 07:44:17 +0000
Message-ID: <248866.c1783736905@nixpkgs.nixlore.dev>
In-Reply-To: <248866@nixpkgs.nixlore.dev>
References: <248866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248866#issuecomment-1783736905
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport this to 23.05?
> 
> I'm seeing errors on 23.05 because some inconsistency happened:
> 
> ```
> [ERROR]   stderr) error: anonymous function at /nix/store/r5b4xjc4gvraxdslr98f1qpn62vp3gw8-source/pkgs/development/python-modules/wheel/default.nix:1:1 called with unexpected argument 'flit-core'
> [ERROR]   stderr)
> [ERROR]   stderr)        at /nix/store/r5b4xjc4gvraxdslr98f1qpn62vp3gw8-source/lib/customisation.nix:80:16:
> [ERROR]   stderr)
> [ERROR]   stderr)            79|     let
> [ERROR]   stderr)            80|       result = f origArgs;
> [ERROR]   stderr)              |                ^
> [ERROR]   stderr)            81|
> [ERROR]   stderr) (use '--show-trace' to show detailed location information)
> [ERROR]  failure) Child process exited with error code: 1
> ```
> 
> And 23.05 is still using the old wheel package:
> 
> ```
> cat /nix/store/r5b4xjc4gvraxdslr98f1qpn62vp3gw8-source/pkgs/development/python-modules/wheel/default.nix
> { lib
> , buildPythonPackage
> , fetchFromGitHub
> , bootstrapped-pip
> , setuptools
> }:
> 
> buildPythonPackage rec {
>   pname = "wheel";
>   version = "0.38.4";
>   format = "other";
> 
>   src = fetchFromGitHub {
>     owner = "pypa";
>     repo = pname;
>     rev = version;
>     hash = "sha256-yZLU0t/nz6kfnnoLL15bybOxN4+SJUaTJsCpGffl1QU=";
>     name = "${pname}-${version}-source";
>     postFetch = ''
> ...
> ```

I don't think it fits backporting criteria, also 23.11 is imminent
