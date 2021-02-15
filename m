From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_bootstrap: remove top-level attribute
Date: Mon, 15 Feb 2021 18:32:30 +0000
Message-ID: <113113.rc576368316@nixpkgs.nixlore.dev>
In-Reply-To: <113113.patch.0f69e0211e18@nixpkgs.nixlore.dev>
References: <113113@nixpkgs.nixlore.dev> <113113.patch.0f69e0211e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113113#discussion_r576368316
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/bootstrap.nix b/pkgs/development/compilers/go/bootstrap.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, srcOnly, fetchurl, callPackage, Security }:
> +
> +let
> +go_bootstrap = if stdenv.isAarch64 then
> +  srcOnly {
> +    name = "go-1.8-linux-arm64-bootstrap";
> +    src = fetchurl {
> +      url = "https://cache.xor.us/go-1.8-linux-arm64-bootstrap.tar.xz";

This file is still not accessible if not for cache.nixos.org:

```
* SSL: no alternative certificate subject name matches target host name 'cache.xor.us'
```

It also doesn't feel very trustworthy.

How do you feel about bootstrapping from golang.org binary packages repackaged to look like bootstrap? I have the following for aarch64-darwin locally:

```nix
      (srcOnly {
        name = "go-1.16-rc1-darwin-arm64-bootstrap";
        src = fetchurl {
          url = "https://golang.org/dl/go1.16rc1.darwin-arm64.tar.gz";
          sha256 = "1p9l9qrh5x06jw19bnyfz8hfq6fisxzhc39cq6gwg4xcvn7gxq7m";
        };
      }).overrideAttrs (_: rec {
        installPhase = ''
          mkdir -p $out/share/go $out/bin
          mv bin/* $out/bin
          cp -r . $out/share/go
        '';
      })
```

Same idea would apply to aarch64-linux here, or to any arch that cannot be bootstrapped from go1.4.
