From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Mon, 27 Mar 2023 04:41:29 +0000
Message-ID: <219815.rc1148776250@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1145927337@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1145927337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1148776250
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    substituteInPlace setup.py --replace "cpu_use = 4" "cpu_use = $NIX_BUILD_CORES"
> +  '';
> +
> +  # reason for not using pytestCheckHook is similiar to what
> +  # is already mentioned in pkgs/development/python-modules/typed-ast
> +  # test_cnn test_ops really requires gpus to be useful.
> +  # some of the tests take exceedingly long time.
> +  # the rest of the tests are disabled due to sandbox env.

I tried to do 
```
  preCheck = ''
    PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
  ''

```
which seems to work with a lot of packages with c extension, but it didn't work for me.
