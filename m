From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add `buildGrammar` to `passthru`
Date: Fri, 06 Jan 2023 01:31:35 +0000
Message-ID: <209198.c1373019386@nixpkgs.nixlore.dev>
In-Reply-To: <209198@nixpkgs.nixlore.dev>
References: <209198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209198#issuecomment-1373019386
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/198606#issuecomment-1304595012
> The tree-sitter packaging was not intended to be called from outside, especially build-grammar.nix does not have a stable interface.

I would want to hear from @Profpatsch

if we do end up exposing `buildGrammar`, I would also want to have `nvim-treesitter` use `tree-sitter.buildGrammar` instead (changing this line into `inherit (tree-sitter) buildGrammar;`):
https://github.com/NixOS/nixpkgs/blob/3cb1b521bfb52ca94e9c804e5f984c95483c2b36/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix#L7
