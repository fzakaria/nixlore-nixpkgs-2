From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Mon, 22 May 2023 16:09:45 +0000
Message-ID: <225904.rc1200731679@nixpkgs.nixlore.dev>
In-Reply-To: <225904.patch.68c60efed21c@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.patch.68c60efed21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1200731679
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
> @@ -10,26 +10,37 @@
> [...]
> -    gtest
> -  ];
> +  # NOTE: buildPythonPackage only accounts for preInstallCheck, not for
> +  # preCheck
> +  checkTarget = "xtest";
> +  preInstallCheck = ''
> +    make $checkTarget
> +  '';

We can add `pytestCheckHook` and `setuptools` to `nativeCheckInputs` and run tests under "test_python/".
