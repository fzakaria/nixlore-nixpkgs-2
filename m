From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olm: 3.2.1 -> 3.2.2
Date: Wed, 24 Feb 2021 15:17:23 +0000
Message-ID: <114245.rc582046082@nixpkgs.nixlore.dev>
In-Reply-To: <114245.patch.3229e1d35602@nixpkgs.nixlore.dev>
References: <114245@nixpkgs.nixlore.dev> <114245.patch.3229e1d35602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114245#discussion_r582046082
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-olm/default.nix b/pkgs/development/python-modules/python-olm/default.nix
> @@ -17,12 +17,13 @@ buildPythonPackage {
>      future
>    ] ++ lib.optionals (!isPy3k) [ typing ];
>  
> +  # Some required libraries for testing are not packaged yet.
>    doCheck = false;
> +  pythonImportsCheck = [ "olm" ];
>  
>    meta = with lib; {

```suggestion
  meta = {
```
