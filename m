From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide-bin: init at 0.10.3
Date: Wed, 22 Mar 2023 02:08:08 +0000
Message-ID: <222451.c1478823725@nixpkgs.nixlore.dev>
In-Reply-To: <222451@nixpkgs.nixlore.dev>
References: <222451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222451#issuecomment-1478823725
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fast response!

> ```
> /nix/store/klq9rrif8ip29d338wwmbpvl3qk1lwp9-stdenv-darwin/setup: line 1604: /usr/bin/hdiutil: Operation not permitted
> ```

This is probably due to your terminal emulator don't have "Full Disk Access", because `neovide`'s macOS binary release is in `.dmg.zip` format, I wasn't able to use `undmg` to extract the `.app` file so went on this hacky trying to mount the dmg file to copy out the `.app` file.

> Wouldn't it make more sense to fix `neovide` instead?

And yes, it makes more sense to fix `neovide` but I wasn't able to figure out how to use `rustPlatform.buildRustPackage` to produce the same result as running `cargo bundle --release --target=x86_64-apple-darwin` or `cargo bundle --release --target=aarch64-apple-darwin`.

It'd be great if you could point me a few directions to look at. Thanks!
