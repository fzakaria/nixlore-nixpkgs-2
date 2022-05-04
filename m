From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix sile for darwin platforms now that there is a makeBinaryWrapper solution
Date: Wed, 04 May 2022 22:20:01 +0000
Message-ID: <171473.c1117987363@nixpkgs.nixlore.dev>
In-Reply-To: <171473@nixpkgs.nixlore.dev>
References: <171473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171473#issuecomment-1117987363
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have naively tried an override in a nix flake and a local copy of the sile package as an attempt to fix this:

```nix
{
  inputs = {
    nixpkgs.url = "nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {self, nixpkgs, flake-utils}:
  flake-utils.lib.eachDefaultSystem (system:
  let
    pkgs = import nixpkgs { inherit system; };
    sile = with pkgs; (callPackage ./package.nix { makeWrapper = pkgs.makeBinaryWrapper; });
  in {
      defaultPackage = sile;
  });
}
```

and I still get this kind of error:

```
/nix/store/ysiz8w1ga4mb3psw2hiphyvjswyaa7bm-sile-0.12.5/bin/sile: line 2: SYSTEM_SILE_PATH: command not found
/nix/store/ysiz8w1ga4mb3psw2hiphyvjswyaa7bm-sile-0.12.5/bin/sile: line 3: SHARED_LIB_EXT: command not found
/nix/store/ysiz8w1ga4mb3psw2hiphyvjswyaa7bm-sile-0.12.5/bin/sile: line 5: syntax error near unexpected token `('
/nix/store/ysiz8w1ga4mb3psw2hiphyvjswyaa7bm-sile-0.12.5/bin/sile: line 5: `local executable = debug.getinfo(1, "S").short_src'
```

Which indicates that it isn't using the binary wrapper? I'm not sure if I'm doing something wrong or if it's less simple than just passing in the binary wrapper instead of the regular wrapper.
