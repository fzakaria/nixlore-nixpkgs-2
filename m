From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Tue, 14 Mar 2023 00:03:13 +0000
Message-ID: <219815.rc1134734021@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1131966082@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1131966082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1134734021
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "cpu_use = 4" "cpu_use = $NIX_BUILD_CORES"
> +  '';
> +
> +  # test_cnn test_ops really requires gpus to be useful.
> +  # some of the tests take exceedingly long time.
> +  # the rest of the tests are disabled due to sandbox env.
> +  checkPhase = ''

added
