From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer's wrapper shouldn't set `RUST_SRC_PATH`
Date: Tue, 24 Jan 2023 16:04:06 +0000
Message-ID: <212439.c1402194448@nixpkgs.nixlore.dev>
In-Reply-To: <212439@nixpkgs.nixlore.dev>
References: <212439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212439#issuecomment-1402194448
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using neovim/coc.nvim with `rust-analyzer` from nixos-unstable for everyday development and have not seen this error before. `cargo` should NOT be run inside the std and it would fail anyway, because building std requires complex configurations and a nightly compiler.

My guess is that you are trying to open `RUST_SRC_PATH` as a *normal* project (or opening another `rust-analyzer` for the new file?), rather than a *dependency library*, thus it automatically runs `cargo check` by default.

From the screenshot, you seems to be using neovim/native-lsp. IIRC, there's a bug that nvim-lspconfig trying to create new rust-analyzer sessions for dependency crates when `autostart = true`. If that's your case, could you set `autostart = false` and try again? You could also test the neovim/coc.nvim setup.
