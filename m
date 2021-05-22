From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Sat, 22 May 2021 18:36:11 +0000
Message-ID: <123298.c846447427@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-846447427
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, it could help to see the build log for cmake configuration with `--trace`:
```
nix build --expr '(import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/61e49ba58b487b49832028a1829f50fd2abcab06.tar.gz"; sha256 = "sha256:1zb7i12i8r97n5fir6wyz4wwcxmkm4d0r3s1qv445x1f4rv0lr3x"; }) { system = "x86_64-darwin"; }).webkitgtk.overrideAttrs (old: { cmakeFlags = old.cmakeFlags ++ [ "--trace" ]; })' --option sandbox false --option cores 4
```
