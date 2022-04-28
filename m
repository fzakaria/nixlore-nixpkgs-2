From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: topgrade fails to build on darwin x86_64
Date: Thu, 28 Apr 2022 13:23:43 +0000
Message-ID: <170640.c1112199388@nixpkgs.nixlore.dev>
In-Reply-To: <170640@nixpkgs.nixlore.dev>
References: <170640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170640#issuecomment-1112199388
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried working your PR into an overlay:
```
    (self: super: {
      topgrade = super.topgrade.overrideAttrs
        (oldAttrs: {
          buildInputs = oldAttrs.buildInputs or [ ] ++ lib.optionals pkgs.stdenv.isDarwin
            (with pkgs.darwin.apple_sdk.frameworks; [ Cocoa CoreServices ]);
        });
    })
```

I get the same `ld: symbol(s) not found for architecture x86_64` error I posted above (the final error block in the original report)
