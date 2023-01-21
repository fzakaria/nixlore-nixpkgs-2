From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Improve error from `stdenv` when `srcs` is used with colliding directories
Date: Sat, 21 Jan 2023 12:26:56 +0000
Message-ID: <211910.c1399242192@nixpkgs.nixlore.dev>
In-Reply-To: <211910@nixpkgs.nixlore.dev>
References: <211910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211910#issuecomment-1399242192
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> :b pkgs.stdenv.mkDerivation { name = "test"; srcs = [ (builtins.getFlake "nixpkgs") (builtins.getFlake "home-manager") ]; }
error: builder for '/nix/store/yq9dsbazpyhihrli91wbqln1ns0qfgg4-test.drv' failed with exit code 1;
       last 6 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/sz97qg3wgd5kmlns36vzna4rb75b8jnf-source
       > unpacking source archive /nix/store/xg2ijnl5x1g64dv2hn23g39k6r5fn3sx-source
       > Cannot copy /nix/store/xg2ijnl5x1g64dv2hn23g39k6r5fn3sx-source to source: destination already exists!
       > Did you specify two "srcs" with the same "name"?
       > do not know how to unpack source archive /nix/store/xg2ijnl5x1g64dv2hn23g39k6r5fn3sx-source
       For full logs, run 'nix log /nix/store/yq9dsbazpyhihrli91wbqln1ns0qfgg4-test.drv'.
```

That's more like it. Any commentary on the exact error output?
