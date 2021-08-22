From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maestral-gui: 1.4.6 -> 1.4.8
Date: Sun, 22 Aug 2021 21:32:21 +0000
Message-ID: <135258.rc693560126@nixpkgs.nixlore.dev>
In-Reply-To: <135258.rc693557230@nixpkgs.nixlore.dev>
References: <135258@nixpkgs.nixlore.dev> <135258.rc693557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135258#discussion_r693560126
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
> @@ -44,8 +45,26 @@ buildPythonPackage rec {
>      "--prefix" "PYTHONPATH" ":" "$out/lib/${python.libPrefix}/site-packages"
>    ];
>  
> -  # no tests
> -  doCheck = false;
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-benchmark

I've disabled the single `"test_performance"` benchmark, is that good enough? I don't know how to do it from setup.cfg, would it need to be patched?
