From: "polarmutex" <polarmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: fix remote plugin manifest generation
Date: Mon, 19 Sep 2022 23:19:12 +0000
Message-ID: <191852.c1251667042@nixpkgs.nixlore.dev>
In-Reply-To: <191852@nixpkgs.nixlore.dev>
References: <191852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191852#issuecomment-1251667042
X-GitHub-Login: polarmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AutoCommands that have the vim special variable "afile" are the ones that are broken like vim-polyglot and neogit when generating the rplugin.vim

Afile is replace with the file name of the current buffer when running the autocommand so running it in ex mode there is nothing to replace it with. 

The neovim commit that broke this (references in the issue) was a refactor in this area. I am not fully confident in my understanding of why this is happening now, but the commit looks right so I believe this needs fixed in nixpkgs. 

So if the -E command option is not needed I think that is the best solution. This is not just a problem in one plugin but any plugin using afile in autocommands and the neovim conmit that broke it looks correct for neovim
