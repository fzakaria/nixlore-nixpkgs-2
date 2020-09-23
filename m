From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Wed, 23 Sep 2020 13:18:00 +0000
Message-ID: <98506.c697358207@nixpkgs.nixlore.dev>
In-Reply-To: <98506@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#issuecomment-697358207
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think an editor would be best configured on a per-basis project too but right now that's too hard. The `configure` attrset is a mess etc.
The module system provides:
- type checking/ discoveribility as you mentioned
- it makes the ability to compose a proper runtime with the filehierarchy supported by (neo)vim. For instance I have this hierarchy https://github.com/teto/home/tree/master/config/nvim (and it's missing treesitter queries / parsers that are not versioned). You can 
have several `runtime."ftplugin/c.vim".text = ''` that will be concatenated and all.

I've been frustrated long enough with the nix vim configuration system and this is the smallest PR I could put that fixed it. I have tried to build the runtime in vim-utils but it was just too hard and not as powerful as the module system. I do plan to improve the vim-utils.nix file (I have some local changes too) but little by little.
