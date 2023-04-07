From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.w1thermsensor: init at 2.0.0
Date: Fri, 07 Apr 2023 21:53:40 +0000
Message-ID: <225226.rc1160985856@nixpkgs.nixlore.dev>
In-Reply-To: <225226.patch.27e4ed7bc051@nixpkgs.nixlore.dev>
References: <225226@nixpkgs.nixlore.dev> <225226.patch.27e4ed7bc051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225226#discussion_r1160985856
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/w1thermsensor/default.nix b/pkgs/development/python-modules/w1thermsensor/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    setuptools
> +  ];
> +
> +  # Don't try to load the kernel module in tests.
> +  W1THERMSENSOR_NO_KERNEL_MODULE = 1;
> +
> +  nativeCheckInputs = [
> +    coverage

We usually don't test coverage unless we really must. Can you remove this and patch out possible calls to `--cov*`.
