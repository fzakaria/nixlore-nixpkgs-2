From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sat, 04 Dec 2021 09:39:05 +0000
Message-ID: <147658.c985999435@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-985999435
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change is not required for tree-sitter per se, it is required for imperative installation of tree-sitter grammars. The supported way to do this in `nix` is doing it declaratively, e.g. like this https://github.com/rvolosatovs/infrastructure/blob/dbbc2579dddb203f780fdf8935bb449887d59ada/nixpkgs/neovim/default.nix#L13.
> 
> Is `libstdc++` already linked into the resulting binary and we are merely fixing the path here or are we adding a new link?
> 
> I don't mind adding support for the imperative approach, but I do mind adding an otherwise-redundant dependency on `cc` for all `neovim` installations by default, therefore I think I'd rather see this guarded by an opt-in config, unless we're just fixing an invalid link in the binary.

the imperative way allows for easy usage on on nixos sysytems or windows, i'd hate to have a way to check if its nix and then link the parsers and somehow find a way for them to be the same.
