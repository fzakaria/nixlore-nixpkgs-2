From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: init at unstable-2023-05-17
Date: Wed, 17 May 2023 19:24:42 +0000
Message-ID: <232471.c1551935134@nixpkgs.nixlore.dev>
In-Reply-To: <232471@nixpkgs.nixlore.dev>
References: <232471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232471#issuecomment-1551935134
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @figsoda for the notes! I have questions and will go one by one.

> Using rust nightly from external sources is not allowed due to the dependency on import-from-derivation

Ah that explains why I needed `--allow ifd` for `nixpkgs-review pr`.

> Instead, you can try adding `RUSTC_BOOTSTRAP = true;`, that can sometimes get around the nightly requirement using stable rust.

I'll try it, but am a bit concerned since upstream `buck2` authors use a specific nightly toolchain pinned to the date. Is there an alternative to that, or is it impossible?

> Consider using `nix-update-script` for `passthru.updateScript`, it will also handle updating `outputHashes`.

Noted! That's great! Since there are [no docs](https://github.com/NixOS/nixpkgs/issues/216321) for it, is there a method you recommend for how to use and configure it?

> The bugs in `nixpkgs-mozilla` might be fixed in [fenix](https://github.com/nix-community/fenix), so if you wan to package buck2 out of tree, this can be an option.The bugs in nixpkgs-mozilla might be fixed in [fenix](https://github.com/nix-community/fenix), so if you wan to package buck2 out of tree, this can be an option.

I'm a bit confused. I should only pursue using fenix if I want to package buck2 outside of tree? Does "tree" refer to `nixpkgs`? If so, I already have a flake that builds buck2 and could just use cacheix, but I'd like to specifically include it in `nixpkgs`, if possible.
