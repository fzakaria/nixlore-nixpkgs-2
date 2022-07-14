From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterlab_server: fix build on darwin
Date: Thu, 14 Jul 2022 12:03:53 +0000
Message-ID: <181426.rc921078380@nixpkgs.nixlore.dev>
In-Reply-To: <181426.patch.c7fe2815f658@nixpkgs.nixlore.dev>
References: <181426@nixpkgs.nixlore.dev> <181426.patch.c7fe2815f658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181426#discussion_r921078380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
> @@ -77,6 +77,8 @@ buildPythonPackage rec {
>    ] ++ lib.optionals stdenv.isDarwin [
>      # attempts to use trashcan, build env doesn't allow this
>      "test_delete"
> +    # server returns wrong status code

```suggestion
    # test is presumable broken in sandbox
```
