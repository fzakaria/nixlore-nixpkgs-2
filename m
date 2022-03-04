From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cobang: init at 0.9.6
Date: Fri, 04 Mar 2022 23:19:50 +0000
Message-ID: <149729.rc819978973@nixpkgs.nixlore.dev>
In-Reply-To: <149729.rc819972280@nixpkgs.nixlore.dev>
References: <149729@nixpkgs.nixlore.dev> <149729.rc819972280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149729#discussion_r819978973
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-zbar/default.nix b/pkgs/development/python-modules/python-zbar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  preBuild = ''
> +    cd python
> +  '';
> +
> +  pythonImportsCheck = [ "zbar" ];
> +
> +  # Three of the tests are failing
> +  doCheck = false;

The reason I disabled the checks is because the tests are contained in this [single file](https://github.com/mchehab/zbar/blob/master/python/test/test_zbar.py). It is possible to call only certain tests from it?
