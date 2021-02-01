From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `nix-prefetch-url --unpack` command and `fetchzip` derivation do not agree on the sha256
Date: Mon, 01 Feb 2021 13:56:43 +0000
Message-ID: <111508.c770874890@nixpkgs.nixlore.dev>
In-Reply-To: <111508@nixpkgs.nixlore.dev>
References: <111508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111508#issuecomment-770874890
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround if you don't want to depend on external tools you can use this "prefetcher"
```console
$ nix-build -E "with import <nixpkgs> {}; fetchzip {url = \"$MYURL\"; sha256 = lib.fakeSha256; }"
this derivation will be built:
  /nix/store/yxv75fm7v05g2npr4x7nihrjxk8f8fx1-source.drv
building '/nix/store/yxv75fm7v05g2npr4x7nihrjxk8f8fx1-source.drv'...

trying https://github.com/coq/coq/archive/V8.13.0.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   113  100   113    0     0    743      0 --:--:-- --:--:-- --:--:--   743
100 8652k    0 8652k    0     0  5057k      0 --:--:--  0:00:01 --:--:-- 6428k
unpacking source archive /build/V8.13.0.zip
error: --- Error --- nix-build
hash mismatch in fixed-output derivation '/nix/store/yxv75fm7v05g2npr4x7nihrjxk8f8fx1-source.drv':
  specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
     got:    sha256-rfpAhSQjv0x+YZ6XY5qvdcOFAVKwH7Qh+HYzbH7FS2o=
```
