From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot access :FZF from within neovim anymore
Date: Tue, 21 Dec 2021 18:43:06 +0000
Message-ID: <90715.c999009996@nixpkgs.nixlore.dev>
In-Reply-To: <90715@nixpkgs.nixlore.dev>
References: <90715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90715#issuecomment-999009996
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything i missed?

Yes. I'm not using Nix to configure my Vim environment so I might not be super helpful, but I think that specifically for fzf, you should somehow `source ${fzf.vim}/share/vim-plugins/fzf/plugin/fzf.vim` in your vimrc before your fzf dependent plugins are loaded. The reason we closed this issue is because we need to reach a consensus regarding how to handle vim plugins like that in general, as discussed a bit in https://github.com/NixOS/nixpkgs/issues/56338 and then we can decide how to address the issue you are experiencing.
