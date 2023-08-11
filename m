From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Fri, 11 Aug 2023 22:06:38 +0000
Message-ID: <245509.c1675455195@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1675455195
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helpfully, the build for [asn2quickder.x86_64-linux](https://hydra.nixos.org/build/231289481/nixlog/1) yielded an error:
```
Executing pypaInstallPhase
usage: python -m installer
       [-h]
       [--destdir path]
       [--prefix path]
       [--compile-bytecode level]
       [--no-compile-bytecode]
       wheel
python -m installer: error: unrecognized arguments: dist/arpa2.quickder_tools-1.7.1-py3-none-any.whl
```
This was because we did not handle installing when a build creates more than one wheel. I updated pypaInstallHook to do this properly now in a loop.
