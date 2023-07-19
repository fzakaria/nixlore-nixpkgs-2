From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Wed, 19 Jul 2023 13:27:36 +0000
Message-ID: <232414.rc1268076246@nixpkgs.nixlore.dev>
In-Reply-To: <232414.patch.0c2bbc42ba6a@nixpkgs.nixlore.dev>
References: <232414@nixpkgs.nixlore.dev> <232414.patch.0c2bbc42ba6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232414#discussion_r1268076246
X-GitHub-Login: SuperSandro2000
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

```suggestion
    pname = wheelName;
```
not sure if that is better or if we should rename the attr in fetchPypi
