From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sat, 04 Dec 2021 11:23:09 +0000
Message-ID: <147658.c986011919@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-986011919
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This change is not required for tree-sitter per se, it is required for imperative installation of tree-sitter grammars. The supported way to do this in `nix` is doing it declaratively, e.g. like this https://github.com/rvolosatovs/infrastructure/blob/dbbc2579dddb203f780fdf8935bb449887d59ada/nixpkgs/neovim/default.nix#L13.
> > 
> > Is `libstdc++` already linked into the resulting binary and we are merely fixing the path here or are we adding a new link?
> > 
> > I don't mind adding support for the imperative approach, but I do mind adding an otherwise-redundant dependency on `cc` for all `neovim` installations by default, therefore I think I'd rather see this guarded by an opt-in config, unless we're just fixing an invalid link in the binary.
> 
> the imperative way allows for easy usage on on nixos sysytems or windows, i'd hate to have a way to check if its nix and then link the parsers and somehow find a way for them to be the same.

I don't see why, tree-sitter grammars are already packaged in `nixpkgs` and `neovim` package supports plugin configuration including tree-sitter.

The OS is irrelevant here, because the change you're suggesting allows compilation and installation of tree-sitter grammars without relying on `nix`.
So you want to allow manually building something that `nix` can already build.

I think this is mostly the question of what we need to support in `nixpkgs`. We have several OS-agnostic plugin management approaches supported for neovim. I think that we should consider those ways of plugin installation "officially supported".
If you used one of the "officially supported" means of neovim plugin installation, you wouldn't have a problem, since you'd rely on tree-sitter grammars already packaged in `nixpkgs`.
The only supported use case for this I see is manually compiling tree-sitter grammars, which are not already packaged in `nixpkgs`, from within neovim. Well, the supported way to do it is to package the grammar.

In fact, I'd argue that I explicitly don't want my neovim installation to be able to silently compile grammars at runtime and rely on that state. This beats the purpose of configuring neovim via `nix` in the first place, since it hurts purity and I want to minimize the local state my editor depends on.

I don't see this change as necessary, but don't object if it's guarded by an opt-in configuration flag.
