From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Fri, 18 Jun 2021 09:46:03 +0000
Message-ID: <118348.c863909711@nixpkgs.nixlore.dev>
In-Reply-To: <118348@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#issuecomment-863909711
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@critbase I am using this package, and it seems to work fine as far as I can tell (with neovim's integrated lsp, configuration below). Do you have more information what failed in emacs' lsp-mode? I think it's worth trying to fix them, and I'd be willing to pick your PR up if you don't want to keep working on it. Can you give me some elisp snippets by any chance that minimally reproduces this? I'm not an emacs user and would have to find out how to configure lsp-mode myself.

Relevant neovim lsp config that I am using:
```lua
lspconfig.kotlin_language_server.setup {
  on_attach = on_attach,
  root_dir = function(fname) return lspconfig.util.find_git_ancestor(fname) end,
  settings = {kotlin = {compiler = {jvm = {target = "11"}}}}
}
```

Where on_attach is basically what [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig#keybindings-and-completion) recommended.
