From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: init at 0.5.0
Date: Sun, 20 Sep 2020 07:22:55 +0000
Message-ID: <97245.c695755092@nixpkgs.nixlore.dev>
In-Reply-To: <97245@nixpkgs.nixlore.dev>
References: <97245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97245#issuecomment-695755092
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in favor of this, there are a lot of known problems when the LS is running on a different elixir version than what was used to compile.

The precompiled version is compiled using Elixir 1.8 as you can see here:

https://github.com/elixir-lsp/elixir-ls/blob/master/.release-tool-versions#L6

This version, when used with a runtime Elixir of 1.10, is known to cause problems with completing names that are in scope due to macro expansion.

I have a derivation in my personal overlay that seems to work reliable.

I have to admit though, that this derivation, as well as the helper function is largely inspired by some code of the user @hauleth.

* the derivation: https://gitlab.com/NobbZ/nix-home-manager-dotfiles/-/blob/master/nix/myOverlay/elixir-lsp/default.nix
* the helper function: https://gitlab.com/NobbZ/nix-home-manager-dotfiles/-/blob/master/nix/myOverlay/elixir-lsp/fetch-mix-deps.nix
