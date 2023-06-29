From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buck2
Date: Thu, 29 Jun 2023 19:25:27 +0000
Message-ID: <226677.c1613680889@nixpkgs.nixlore.dev>
In-Reply-To: <226677@nixpkgs.nixlore.dev>
References: <226677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226677#issuecomment-1613680889
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of yesterday, I have a flake available on my `buck2` fork that you can use to consume the `buck2` binary in your downstream projects easily. For now, consider this a simple workaround. I plan on semi-regular-kinda-ish updating it and rebasing on trunk, and eventually contributing it upstream; see also https://github.com/facebook/buck2/issues/308 

Flake usage is easy. Something like the following should work where you can use `b2` or `buck2.packages."${system}".buck2` inside your flake outputs to refer to it, and you can put it in your `devShells` environment, etc:

```nix
{
  description = "Buck2 demo";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    buck2.url = "github:thoughtpolice/buck2";
  };

  outputs = { self, nixpkgs, flake-utils, buck2 }:
    flake-utils.lib.eachDefaultSystem (system:
      let b2 = buck2.packages."${system}".buck2;
      in ...
    );
}
```

You can also get a binary in your `$PATH` with `nix profile install github:thoughtpolice/buck2`
