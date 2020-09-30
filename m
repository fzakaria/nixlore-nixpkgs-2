From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3 -m venv` creates virtualenv with read-only files that cannot be replaced
Date: Wed, 30 Sep 2020 11:18:45 +0000
Message-ID: <99156.c701326927@nixpkgs.nixlore.dev>
In-Reply-To: <99156@nixpkgs.nixlore.dev>
References: <99156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99156#issuecomment-701326927
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed my suspicion: [`venv.EnvBuilder.setup_scripts()`](https://github.com/python/cpython/blob/3.8/Lib/venv/__init__.py#L291) calls `self.install_scripts(context, path)` with `path=/nix/store/$python/lib/python$version/venv/scripts`, and `install_scripts()` then copies files from under that dir, including a [`shutil.copymode(srcfile, dstfile)`](https://github.com/python/cpython/blob/3.8/Lib/venv/__init__.py#L382) at the end.
