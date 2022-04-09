From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: don't lose packageOverrides for native-bignum and integer-simple
Date: Sat, 09 Apr 2022 02:29:02 +0000
Message-ID: <167956.c1093601395@nixpkgs.nixlore.dev>
In-Reply-To: <167956@nixpkgs.nixlore.dev>
References: <167956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167956#issuecomment-1093601395
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a file that can be used to test this change:

`test.nix`:

```nix
let

  nixpkgs-src = /some/path/to/your/nixpkgs/repo;

  my-overlay = final: prev: {
    haskell = prev.haskell // {
      packageOverrides =
        final.lib.composeExtensions
          (prev.haskell.packageOverrides or (_: _: {}))
          (hfinal: hprev: {
            my-new-package = hfinal.conduit;
          });
    };
  };

  pkgs = import nixpkgs-src { overlays = [my-overlay]; };
in
pkgs.haskell.packages.native-bignum.ghc902.my-new-package
```

If you build this with the change from this PR, it successfully builds `conduit` through the `my-new-package` attribute:

```console
$ nix-build test.nix
...
/nix/store/hcd5c14hcx0dw76cbk9xhnbyf0xs9181-conduit-1.3.4.2
```

However, if you're not using this PR, then you get an error about the `my-new-package` attribute not being able to be found (for instance, with commit d68508397445283e):

```console
$ nix-build test.nix
error: attribute 'my-new-package' missing

       at /home/illabout/temp/what012.nix:21:1:

           21| pkgs.pkgsStatic.haskellPackages.my-new-package
             | ^
```
