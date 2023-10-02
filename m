From: "haampie" <haampie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Mon, 02 Oct 2023 18:27:34 +0000
Message-ID: <253751.c1743529089@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-1743529089
X-GitHub-Login: haampie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert on how nix deals with python package installs, but the setuptools hack where `sys.path` is modified through
```<setuptools prefix>/lib/pythonX.Y/site-packages/distutils-precedence.pth```
at startup only works when `setuptools prefix == python prefix`. That is, setuptools must be installed as a system site package.

That assumption may not hold in nix, it certainly does not in the Spack package manager which like nix also puts python packages in their own prefixes, and lets python locate those through `PYTHONPATH`.

So, if `PYTHONPATH` is all you have, you need to `import setuptools` to "activate" the same hack, s.t. `import distutils` work.
