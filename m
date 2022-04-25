From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint does not build on darwin-x86_64 - undefined symbols
Date: Mon, 25 Apr 2022 22:59:48 +0000
Message-ID: <168984.c1109119619@nixpkgs.nixlore.dev>
In-Reply-To: <168984@nixpkgs.nixlore.dev>
References: <168984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168984#issuecomment-1109119619
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Arriven if you need it to build locally in the meantime you can create an overlay like this

```nix
self: super: {
  golangci-lint = super.golangci-lint.override ({
    # Override https://github.com/NixOS/nixpkgs/pull/166801 which changed this
    # to buildGo118Module because it does not build on Darwin.
    buildGoModule = super.buildGoModule;
  });
}
```

And if you're using `nixos-rebuild`, you can configure `nixpkgs.overlays = [ (import /path/to/this/file.nix) ];` or inline it like 

```nix
{
  # ...

  nixpkgs.overlays = [ 
    (self: super: { 
      # ...
    })
  ];

  # ...
}
```
