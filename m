From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust toolchain can't build hello world crate on `aarch64-darwin`
Date: Fri, 16 Dec 2022 12:26:11 +0000
Message-ID: <206242.c1354689419@nixpkgs.nixlore.dev>
In-Reply-To: <206242@nixpkgs.nixlore.dev>
References: <206242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206242#issuecomment-1354689419
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the swift reply!

> This has nothing to do with rustup, FWIW, you're using Nixpkgs' Cargo.

Hm, yes and no: using the repro steps in the original post, I use the cargo downloaded by rustup and in my [second comment](https://github.com/NixOS/nixpkgs/issues/206242#issuecomment-1353028084) I use nixpkg cargo. Both have the same issue. 

> This is expected behavior (but is addressed with 1.66), you can fix it by adding libiconv to your environment.

Ah, good to know! Switching to 1.66 or nightly indeed does solve the issue for the hello-world crate. I had previously tried that and it didn't fix the situation in the actual code-base that I'm working on, but it turned out that this code-base additionally transitively depends on some unicode crate which I'm guessing is probably an older version of precisely that crate that is also used in older cargo that lead to the same linker error which confused the hell out of me for about 30 minutes. 😅

> you can fix it by adding libiconv to your environment.

If you allow me the somewhat off-topic question: how do I actually do that idiomatically? I tried `nix shell --impure nixpkgs#libiconv` but am still running into the same issue. It appears that it's only adding the `/bin` directory to my PATH. 

I can manually do:

```
export LIBRARY_PATH=/nix/store/p83nb0afw2v5d91h63qa8gsdnpmsy6x0-libiconv-50/lib
```

and it fixes the issue, or do something equivalent with an auto-generated path from the `libiconv` derivation in `programs.zsh.initExtra`, but both kind of seem a bit hacky.
