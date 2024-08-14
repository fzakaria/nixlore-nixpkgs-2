From: "acidghost" <acidghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: Properly wrap clangd to make it usable
Date: Wed, 14 Aug 2024 10:02:19 +0000
Message-ID: <203434.c2288348396@nixpkgs.nixlore.dev>
In-Reply-To: <203434@nixpkgs.nixlore.dev>
References: <203434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203434#issuecomment-2288348396
X-GitHub-Login: acidghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thufschmitt I don't think that's the case (channel `nixos-24.05`):
```
❯ which-else clangd
/nix/store/2fq118rjz93ldsxc0diyfyi1kpm2mwz3-clang-tools-17.0.6/bin/clangd
/nix/store/imfj9dq985b8vl4l6arl90ylbww6iplb-clang-17.0.6/bin/clangd
```

In my shell I resort to
```nix
let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
  pkgs = import nixpkgs { config = {}; overlays = []; };
in

pkgs.mkShellNoCC {
  packages = with pkgs; [
    go
    gopls
    golangci-lint
    delve
    # XXX: clang-tools has to come before clang to set precedence in PATH for clangd
    clang-tools
    clang
    llvm
    lldb
  ];
}
```

P.S.: I'm a total noob to Nix, I might be missing something.
