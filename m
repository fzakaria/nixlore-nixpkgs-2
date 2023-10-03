From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mold: 2.1.0 -> 2.2.0 + refactor
Date: Tue, 03 Oct 2023 04:33:00 +0000
Message-ID: <257084.c1744185179@nixpkgs.nixlore.dev>
In-Reply-To: <257084@nixpkgs.nixlore.dev>
References: <257084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257084#issuecomment-1744185179
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build --impure --expr "with import ./. {}; hello.override (old: { stdenv = useMoldLinker old.stdenv; })"`

```
error: output '/nix/store/z91bxfda9cdpvd453sgh2mgfskq2wdjz-stdenv-linux' is not allowed to refer to the following paths:
         /nix/store/5p7jmbpmq7clb3whbi6kyp50gmg54l2d-zstd-1.5.5
         /nix/store/z299qycrgkch8pa0idkwdsz030m9fyia-tbb-2021.8.0
```

I'll push a fix
