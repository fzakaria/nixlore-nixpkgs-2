From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 21 Jul 2023 21:30:10 +0000
Message-ID: <244696.c1646256492@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#issuecomment-1646256492
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @figsoda You're right!! I was not aware of `vimPlugins.nvim-treesitter.withAllGrammars`, and that did indeed fix my `query: invalid node type` errors.
> 
> What's the best way forward? Is this PR worth it?

I neither didn't know of it, but I still think this PR is worth. This because:
- one could potentially want to install only some grammars, and `vimPlugins.nvim-treesitter.withAllGrammars` does not achieve this,
- grammars from `tree-sitter` could be potentially used from outside NeoVim, and so  we cannot delete them; not deleting them we must maintain them updated.

Now another problem arises: at which version to update the grammars? For the first point we would like the technique of `vimPlugins.nvim-treesitter.withAllGrammars`, for the second point we would prefer the technique of this PR. In any case I doubt it would be useful to have outdated grammars (i.e. update only those which have tags, as it is currently done)
