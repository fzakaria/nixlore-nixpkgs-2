From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.{grammarToPlugin,grammarPlugins}: init
Date: Tue, 27 Dec 2022 16:17:47 +0000
Message-ID: <207908.c1366020837@nixpkgs.nixlore.dev>
In-Reply-To: <207908@nixpkgs.nixlore.dev>
References: <207908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207908#issuecomment-1366020837
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just installing the parser isn't enough, it should bring nvim-treesitter as a dependency.

this should already be possible with this:
```nix
{
  dependencies = with self; [ (nvim-treesitter.withGrammars (p: [ p.org ])) ];
}
```

> This may create a collision problem

this shouldn't be an issue any more after https://github.com/NixOS/nixpkgs/pull/201548

> my understanding is that nvim-treesitter.grammarPlugins.org just brings the parser but that was already available via tree-sitter-grammars.tree-sitter-org-nvim.

true, since all the nvim-treesitter stuff is mostly about keeping the grammars compatible with the queries using the upstream lock file
