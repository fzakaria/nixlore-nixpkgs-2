From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdf5: make possible to use the v1.10 API
Date: Thu, 08 Apr 2021 07:23:44 +0000
Message-ID: <118454.rc609390301@nixpkgs.nixlore.dev>
In-Reply-To: <118454.rc609157022@nixpkgs.nixlore.dev>
References: <118454@nixpkgs.nixlore.dev> <118454.rc609157022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118454#discussion_r609390301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -110,6 +110,12 @@ buildPythonPackage rec {
>      "test_clipboard"
>    ];
>  
> +  disabledTestPaths = [
> +    # some test in this file either crashes python or hangs for hours
> +    # TODO: figure out why and how to fix it
> +    "tests/io/pytables/test_pytables_missing.py"

Nothing to worry about. Sometimes you just need a second pair of eyes.
