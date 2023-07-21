From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Fri, 21 Jul 2023 08:08:54 +0000
Message-ID: <232414.rc1270367950@nixpkgs.nixlore.dev>
In-Reply-To: <232414.rc1268076246@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev> <232414.rc1268076246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#discussion_r1270367950
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -48,11 +48,12 @@ buildPythonPackage rec {
> [...]
>    format = "setuptools";
> +  wheelPname = "Twisted";
>  
>    disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
> -    pname = "Twisted";
> +    pname = wheelPname;

I think `wheelPname` is better because it is more intuitive that you need to put the value that you would be putting in `pname` and not in `name`. The wheel files that are generated include the pname and version (aka name), so here we really care about the pname part.
