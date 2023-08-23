From: "stevalkr" <stevalkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold can't find libstdc++.so.6
Date: Wed, 23 Aug 2023 13:31:51 +0000
Message-ID: <250898.c1689972902@nixpkgs.nixlore.dev>
In-Reply-To: <250898@nixpkgs.nixlore.dev>
References: <250898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250898#issuecomment-1689972902
X-GitHub-Login: stevalkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This solved the issue

```nix
let
  mkShell = pkgs.mkShell.override { stdenv = pkgs.stdenvAdapters.useMoldLinker pkgs.stdenv; };
in mkShell { ... }
```
