From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer's wrapper shouldn't set `RUST_SRC_PATH`
Date: Sat, 15 Apr 2023 18:53:31 +0000
Message-ID: <212439.c1509926697@nixpkgs.nixlore.dev>
In-Reply-To: <212439@nixpkgs.nixlore.dev>
References: <212439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212439#issuecomment-1509926697
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using neovim/coc.nvim with `rust-analyzer` from nixos-unstable for everyday development and have not seen this error before. `cargo` should NOT be run inside the std and it would fail anyway, because building std requires complex configurations and a nightly compiler.
> 
> My guess is that you are trying to open `RUST_SRC_PATH` as a _normal_ project (or opening another `rust-analyzer` for the new file?), rather than a _dependency library_, thus it automatically runs `cargo check` by default.

If you go to definition to standard library, what file will be opened? I'm not using rustup, so I have the same problem. Rust-analyzer uses library from nix store (`RUST_SRC_PATH` env from wrapper). When it opens a file outside of a workspace directory (std library) it spawns a new rust-analyzer for new workspace directory. But rust-analyzer fails there because it's in a read-only nix store.

It only works for me, if instead of cargo/rustc I install rustup, unwrapped rust-analyzer (so `RUST_SRC_PATH` is not set), then I do `rustup component add rust-src` so it downloads std in my home directory. After that go to definition goes to writable directory and rust-analyzer works there. But I'd like something more nix-like.
