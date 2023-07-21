From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Fri, 21 Jul 2023 08:10:28 +0000
Message-ID: <232414.rc1270370253@nixpkgs.nixlore.dev>
In-Reply-To: <232414.rc1268076246@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev> <232414.rc1268076246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#discussion_r1270370253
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

> not sure if that is better or if we should rename the attr in fetchPypi

Most times the value will be the same. I can add that attribute there, and assert you're setting only one of both. Since those derivations are FODs, changes there shouldn't produce mass rebuilds.
