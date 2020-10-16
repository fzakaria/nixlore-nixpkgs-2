From: "bensleveritt" <bensleveritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visidata on macOS fails from ftpfs.py test
Date: Fri, 16 Oct 2020 11:13:17 +0000
Message-ID: <100595.c709983169@nixpkgs.nixlore.dev>
In-Reply-To: <100595@nixpkgs.nixlore.dev>
References: <100595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100595#issuecomment-709983169
X-GitHub-Login: bensleveritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info. Still blundering around somewhat, but [should something like this work](https://github.com/bensleveritt/nixpkgs/commit/2412b4ff2eae8c080adce6464400da8fbc79b6c7)?

I've not been able to test it as `nix-build -A python38Packages.fonttools` from the root nixpkg checkout fails:

```
...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:460: tificc] Error 1
make[1]: Leaving directory '/private/var/folders/ld/jx0rtyjx17b49vq5tftv6_wc0000gn/T/nix-build-lcms2-2.11.drv-0/lcms2-2.11/utils/tificc'
test_state_abbr (tests.providers.test_address.TestEnUS) ... ok
make: *** [Makefile:476: all-recursive] Error 1
builder for '/nix/store/3wvqd8846fm70ryzr2c1wyz3b4i9x2in-lcms2-2.11.drv' failed with exit code 2
```

Is there something special about `nix-build`, Python and macOS or is there something wrong with my Nix?
