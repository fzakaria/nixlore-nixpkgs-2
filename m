From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: extend python test with site-packages import
Date: Sun, 24 May 2020 16:26:41 +0000
Message-ID: <88787.rc429652982@nixpkgs.nixlore.dev>
In-Reply-To: <88787.rc429651145@nixpkgs.nixlore.dev>
References: <88787@nixpkgs.nixlore.dev> <88787.rc429651145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88787#discussion_r429652982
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

And on another thought, it just feels wrong if `venv` or `virtualenv` is present and usable in `python.withPackages` but one can not access the site-packages.
