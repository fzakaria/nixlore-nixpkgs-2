From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Thu, 24 Sep 2020 15:29:17 +0000
Message-ID: <96456.rc494412184@nixpkgs.nixlore.dev>
In-Reply-To: <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev> <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#discussion_r494412184
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -1,42 +1,71 @@
> [...]
> -    LC_ALL="en_US.UTF-8" pytest \
> -      --deselect tests/test_black.py::BlackTestCase::test_expression_diff \
> -      --deselect tests/test_black.py::BlackTestCase::test_cache_multiple_files \
> -      --deselect tests/test_black.py::BlackTestCase::test_failed_formatting_does_not_get_cached
> +  checkInputs =  [ pytestCheckHook ];
> +
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin"

does LC_ALL still need set?
