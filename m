From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: extend python test with site-packages import
Date: Sun, 24 May 2020 16:23:40 +0000
Message-ID: <88787.rc429652735@nixpkgs.nixlore.dev>
In-Reply-To: <88787.rc429651145@nixpkgs.nixlore.dev>
References: <88787@nixpkgs.nixlore.dev> <88787.rc429651145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88787#discussion_r429652735
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests/test_python.py b/pkgs/development/interpreters/python/tests/test_python.py
> @@ -46,6 +46,12 @@ def test_base_prefix(self):
>      def test_python_version(self):
>          self.assertTrue(platform.python_version().startswith(PYTHON_VERSION))
>  
> +    @unittest.skipIf(IS_NIXENV and IS_VENV, "TODO: Import from site-package does not work in nixenv-venv.")

Hm, there are quite a few issues open with that, but then again i don't really know the exact use cases. For me it all started with that i wanted to build rust `servo`, this needs `mach` and this needs `psutil` and then i was in the situation that when having a `nix-shell --pure` with `python.withPackages` and `psutil`, the `mach` build would not use the  `psutil` from `python.withPackages` but trying to build a fresh one which does not succeed since `gcc` is not present because it's a pure shell and for `servo` to build it went with `clang`.

I don't even know if that counts as use case, because i don't even understand if the `mach` system is trying to use `venv` or `virtualenv` features, and i cannot understand why it is not using the prebuild `psutil` and thought it might be related.
