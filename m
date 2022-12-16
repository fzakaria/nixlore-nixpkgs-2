From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust toolchain can't build hello world crate on `aarch64-darwin`
Date: Fri, 16 Dec 2022 12:55:13 +0000
Message-ID: <206242.c1354727825@nixpkgs.nixlore.dev>
In-Reply-To: <206242@nixpkgs.nixlore.dev>
References: <206242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206242#issuecomment-1354727825
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, yes and no: using the repro steps in the original post, I use the cargo downloaded by rustup and in my [second comment](https://github.com/NixOS/nixpkgs/issues/206242#issuecomment-1353028084) I use nixpkg cargo. Both have the same issue.

Oops, you're right, didn't notice that.

> > you can fix it by adding libiconv to your environment.
> 
> If you allow me the somewhat off-topic question: how do I actually do that idiomatically? I tried `nix shell --impure nixpkgs#libiconv` but am still running into the same issue. It appears that it's only adding the `/bin` directory to my PATH.

So this is going to sound weird, but does `nix-shell -p libiconv` properly set `LIBRARY_PATH`? (Not sure off the top of my head.)

The idiomatic method is to use per-project development environments by way of `pkgs.mkShell` ([manual](https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-mkShell)), which will definitely specify the library where it's needed.
