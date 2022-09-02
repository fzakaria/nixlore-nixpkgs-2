From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling aarch64-multiplatform elm package returns Error "attribute 'runtimeShell' missing"
Date: Fri, 02 Sep 2022 15:58:12 +0000
Message-ID: <188296.c1235665755@nixpkgs.nixlore.dev>
In-Reply-To: <188296@nixpkgs.nixlore.dev>
References: <188296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188296#issuecomment-1235665755
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should also probably add something like:

```
nativeBuildInputs = drv.nativeBuildInputs or [] ++ [ pkgs.makeWrapper ];
```

to the expression for elm.

__Warning__ I don't think this will work with cabal2nix expression - we need to figure this out
