From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: 8.1.0 -> 8.1.1
Date: Fri, 05 Mar 2021 17:29:26 +0000
Message-ID: <114909.c791567303@nixpkgs.nixlore.dev>
In-Reply-To: <114909@nixpkgs.nixlore.dev>
References: <114909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114909#issuecomment-791567303
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-update python3Packages.pillow
error: 'flake' is not a recognised command
Try 'nix --help' for more information.
$ nix eval --json (with import ./. {};
    let
      pkg = python3Packages.pillow;
      position = if pkg ? isRubyGem then
        builtins.unsafeGetAttrPos "version" pkg
      else
        builtins.unsafeGetAttrPos "src" pkg;
    in {
      name = pkg.name;
      old_version = (builtins.parseDrvName pkg.name).version;
      filename = position.file;
      line = position.line;
      urls = pkg.src.urls or null;
      url = pkg.src.url or null;
      rev = pkg.src.url.rev or null;
      hash = pkg.src.outputHash;
      mod_sha256 = pkg.modSha256 or null;
      vendor_sha256 = pkg.vendorSha256 or null;
      cargo_sha256 = pkg.cargoSha256 or null;
    })
fetch https://pypi.org/pypi/Pillow/json
Not updating version, already 8.1.1
$ nix-prefetch (import ./. {}).python3Packages.pillow
The package python3.8-Pillow-8.1.1 will be fetched as follows:
> fetchurl {
>   hash = "";
>   sha256 = "1fnvc07m15fv59bdlkds1q7rl9jrr3cbbn69sfqvzvdpjbknhxl9";
>   url = "mirror://pypi/P/Pillow/Pillow-8.1.1.tar.gz";
> }
```

:/
