From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Tue, 25 May 2021 14:42:59 +0000
Message-ID: <123298.c847929350@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-847929350
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it's not searching for cmakeconfig.h in the build directory for some files.

This is very interesting. Could you please also get a log with `NIX_DEBUG=1`
```
nix build --expr '(import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/61e49ba58b487b49832028a1829f50fd2abcab06.tar.gz"; sha256 = "sha256:1zb7i12i8r97n5fir6wyz4wwcxmkm4d0r3s1qv445x1f4rv0lr3x"; }) { system = "x86_64-darwin"; }).webkitgtk.overrideAttrs (old: { NIX_DEBUG=1; })' --option sandbox false --option cores 4
```
I wonder if cc-wrapper strips the include path for some reason.
