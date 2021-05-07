From: "evalexpr" <evalexpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dask-image ignore more flake8 failures
Date: Fri, 07 May 2021 20:18:37 +0000
Message-ID: <122101.c834748471@nixpkgs.nixlore.dev>
In-Reply-To: <122101@nixpkgs.nixlore.dev>
References: <122101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122101#issuecomment-834748471
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please disable flake8 tests completely, remove `nativeBuildInputs`, and use `pytestCheckHook`.

Done. Although, the `setup.cfg` for this repository contains:

```
[tool:pytest]
addopts = --flake8
```

which fails when using `pytestCheckHook` with:

```
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --flake8
  inifile: /build/dask-image-0.5.0/setup.cfg
  rootdir: /build/dask-image-0.5.0
```

Do you know a better solution to remove that flag without the `substituteInPlace` change I made? maybe a patch?
