From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.llfuse: fix cross
Date: Sat, 13 Nov 2021 00:21:13 +0000
Message-ID: <145655.rc748651994@nixpkgs.nixlore.dev>
In-Reply-To: <145655.patch.5ba0f48841b5@nixpkgs.nixlore.dev>
References: <145655@nixpkgs.nixlore.dev> <145655.patch.5ba0f48841b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145655#discussion_r748651994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
> @@ -31,8 +31,13 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ contextlib2 ];
>  
> +  preConfigure = ''
> +    substituteInPlace setup.py --replace \
> +        "'pkg-config'" "'${stdenv.cc.targetPrefix}pkg-config'"

```suggestion
    substituteInPlace setup.py \
      --replace "'pkg-config'" "'${stdenv.cc.targetPrefix}pkg-config'"
```
