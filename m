From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: output not reproducible
Date: Mon, 20 Jul 2020 13:51:12 +0000
Message-ID: <93518.c661052629@nixpkgs.nixlore.dev>
In-Reply-To: <93518@nixpkgs.nixlore.dev>
References: <93518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93518#issuecomment-661052629
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build your code, I get the following error:

```
hash mismatch in fixed-output derivation '/nix/store/hakk1h2s2031njwn0zi6kxly7m4lbcw3-Agave-Regular.ttf':
  wanted: sha256-aib3lolRkcY4GSiBMVDDvG6bKEZiWfhl2AZ0KyPbEoE=
  got:    sha256-MTq4mBLSSKDNWV1XH6hBg+bvuYL+91jCx9T/CGcoJrU=
error: --- Error ------------------------------------------------------------------------ nix-build
```

I assume you didn't change the `sha256` to a random value after modifying `postFetch`? If not (and a fixed-output path with the given `sha256` exists in your store), nothing will be re-downloaded. See also https://github.com/NixOS/nix/issues/969
