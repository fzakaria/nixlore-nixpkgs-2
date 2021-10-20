From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [cargo-binutils] Failed to execute tool: xxx, No such file or directory.
Date: Wed, 20 Oct 2021 14:49:31 +0000
Message-ID: <142304.c947744106@nixpkgs.nixlore.dev>
In-Reply-To: <142304@nixpkgs.nixlore.dev>
References: <142304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142304#issuecomment-947744106
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You  need the `llvm-tools-preview` component, see https://github.com/rust-embedded/cargo-binutils#installation

both `rust-readobj` and `rust-objdump` works for me with the complete profile
```sh
nix shell nixpkgs#cargo-binutils github:nix-community/fenix#complete.toolchain -c rust-objdump
```
this is for fenix, oxalica's overlay should have something similar too
