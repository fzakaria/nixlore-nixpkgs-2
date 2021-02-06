From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: fix build
Date: Sat, 06 Feb 2021 18:31:21 +0000
Message-ID: <111079.rc571468977@nixpkgs.nixlore.dev>
In-Reply-To: <111079.rc569893164@nixpkgs.nixlore.dev>
References: <111079@nixpkgs.nixlore.dev> <111079.rc569893164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111079#discussion_r571468977
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
> @@ -46,12 +46,15 @@ buildPythonPackage rec {
>    checkInputs = [
>      aiosqlite
>      databases
> +    pytest-asyncio
> +    pytest-cov

It's just not helpful and adds noise to the build process and the patching would be quite stable in most cases.

```
sed -i "/--cov/d" setup.cfg
```
