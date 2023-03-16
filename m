From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 16 Mar 2023 19:47:42 +0000
Message-ID: <209870.c1472645803@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1472645803
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can evaluate locally easily.

> (and most commands accept --argstr system aarch64-linux) Maybe I'm missing your point?

Okay: according to the above, the full release builds correctly on `x86_64-linux` at `73e9546bf55058bd7aa4a44ad5006c143f39afa1`:

```
$ git rev-parse HEAD
73e9546bf55058bd7aa4a44ad5006c143f39afa1

$ nix-instantiate nixos/release.nix --argstr system x86_64-linux
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/4spmwyg2ww6k1gxkwadsqdj3zyiin91v-nixos-channel-23.05pre130979.gfedcba.drv
/nix/store/44wyg0ngz3cwmgp18mj8gk0haf2qc116-options.json.drv

$ nix-build nixos/release.nix --argstr system x86_64-linux
/nix/store/gi401vigfs39i4136zwkmv9q5s7v5chz-nixos-channel-23.05pre130979.gfedcba
/nix/store/f7d1lc2i1yiwq8785xrqgybgwpm70hxx-options.json
```
