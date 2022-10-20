From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.12.1 -> 5.15.0
Date: Thu, 20 Oct 2022 12:18:36 +0000
Message-ID: <196410.c1285447301@nixpkgs.nixlore.dev>
In-Reply-To: <196410@nixpkgs.nixlore.dev>
References: <196410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196410#issuecomment-1285447301
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work on my system. It builds, but when I try to run it, I get
```
Traceback (most recent call last):
  File "/nix/store/nhssah562br1kj01d3m86i11n5zfb0bl-ulauncher-5.15.0/bin/.ulauncher-wrapped", line 28, in <module>
    from ulauncher.main import main
  File "/nix/store/nhssah562br1kj01d3m86i11n5zfb0bl-ulauncher-5.15.0/lib/python3.10/site-packages/ulauncher/main.py", line 16, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/0r0x4g07zd3nrrrlla8hfzsg88sfp0as-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
That's why in https://github.com/NixOS/nixpkgs/pull/189505, `gobject-introspection` was moved to `nativeBuildInputs`, which fixes that error. You seem to have undone that change. When I add it back, `ulauncher` works.
