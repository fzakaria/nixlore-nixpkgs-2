From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: fix build
Date: Fri, 05 Feb 2021 15:46:53 +0000
Message-ID: <111079.rc571062305@nixpkgs.nixlore.dev>
In-Reply-To: <111079.rc569893164@nixpkgs.nixlore.dev>
References: <111079@nixpkgs.nixlore.dev> <111079.rc569893164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111079#discussion_r571062305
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

Patch out these lines in postPatch instead: https://github.com/encode/starlette/blob/ea1990415ebef516e17f2cb724a1c4384c479597/setup.cfg#L20-L22
