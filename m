From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: 0.17.0 -> 1.0.2
Date: Sat, 03 Apr 2021 09:47:36 +0000
Message-ID: <118303.c812842086@nixpkgs.nixlore.dev>
In-Reply-To: <118303@nixpkgs.nixlore.dev>
References: <118303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118303#issuecomment-812842086
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the Makefile from source in a nix-shell and the Makefile generates a `cargo` call with `--manifest-path lib/cli/Cargo.toml --bin wasmer`.

Adding just `--bin wasmer` is insufficient without also setting the manifest path.

Similarly, following https://github.com/wasmerio/wasmer/blob/master/Makefile#L22, seems that the sensible combination of back-end and compiler is *cranelift+JIT*.

@SuperSandro2000 ... enabling all back-ends and compilers gives some LLVM errors which I'd rather not get into right now.

Respun with the above changes and enabled tests while I was at it :)
