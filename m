From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fetchurl: Allow passing curl options with spaces
Date: Fri, 18 Mar 2022 00:53:20 +0000
Message-ID: <164662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164662
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
It previously was impossible to pass arguments with spaces with `curlOpts`. This commit makes it possible with

    curlOptsList = [ "-H" "Some: Header" ];

This is fully backwards compatible, because the behavior of `curlOpts` is maintained, though it now throws a warning if a list is passed to it.

Fixes https://github.com/NixOS/nixpkgs/issues/41820 and https://github.com/NixOS/nixpkgs/issues/90034

###### Things done

Tested with
```nix
let pkgs = import ./. {};
in pkgs.fetchurl {
  url = "https://httpbin.org/headers";
  sha256 = "0000000000000000000000000000000000000000000000000000";
  curlOptsList = [
    "-s"
    "-H"
    ''Hello: Test '" <- these are some quotes''
  ];
  postFetch = "${pkgs.jq}/bin/jq -r '.headers.Hello' $out";
}
```
which sets the `Hello` header using `-H`, and `curl`s some API that returns the sent HTTP headers as a JSON response, then prints the `Hello` header that was sent
```
this derivation will be built:
  /nix/store/0s6z6jq9riri601gjgkw1rawm2d1z8ci-headers.drv
Resolved derivation: '/nix/store/0s6z6jq9riri601gjgkw1rawm2d1z8ci-headers.drv' -> '/nix/store/hzyjjn9y9m93cq887kmryvcr6h820349-headers.drv'...
building '/nix/store/hzyjjn9y9m93cq887kmryvcr6h820349-headers.drv'...

trying https://httpbin.org/headers
Test '" <- these are some quotes
error: hash mismatch in fixed-output derivation '/nix/store/hzyjjn9y9m93cq887kmryvcr6h820349-headers.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-Ycaj2hgkcF36d9oI3gPTPqOubJjJkytN1p78cyaIVFM=
error: build of '/nix/store/0s6z6jq9riri601gjgkw1rawm2d1z8ci-headers.drv' failed
```
If you were to use `curlOpts` for this instead, this would be the error and behavior:
```
trace: warning: fetchurl for https://httpbin.org/headers: curlOpts is a list ([ "-s" "-H" "Hello: Test '\" <- these are some quotes" ]), which is not supported anymore.
- If you wish to get the same effect as before, for elements with spaces (even if escaped) to expand to multiple curl arguments, use a string argument instead:
  curlOpts = "-s -H Hello: Test '\" <- these are some quotes";
- If you wish for each list element to be passed as a separate curl argument, allowing arguments to contain spaces, use curlOptsList instead:
  curlOptsList = [ "-s" "-H" "Hello: Test '\" <- these are some quotes" ];
this derivation will be built:
  /nix/store/y491zn21n61hhpykkc2lqcgkk8vvalh8-headers.drv
Resolved derivation: '/nix/store/y491zn21n61hhpykkc2lqcgkk8vvalh8-headers.drv' -> '/nix/store/sdxfnfsgy8lggfy515qw2yg326r8g6a9-headers.drv'...
building '/nix/store/sdxfnfsgy8lggfy515qw2yg326r8g6a9-headers.drv'...
error checking the existence of https://tarballs.nixos.org/sha256/0000000000000000000000000000000000000000000000000000:
curl: (6) Could not resolve host: Test
curl: (6) Could not resolve host: '"
curl: (6) Could not resolve host: <-
curl: (6) Could not resolve host: these
curl: (6) Could not resolve host: are
curl: (6) Could not resolve host: some
curl: (6) Could not resolve host: quotes
curl: (22) The requested URL returned error: 404
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164662
base-commit: a5282b8bfc8ba84ce2f7ec6da470d16f579a1419
