From: "p3t33" <p3t33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter: declarative install of parsers causes errors
Date: Wed, 28 Dec 2022 20:35:46 +0000
Message-ID: <189838.c1366903141@nixpkgs.nixlore.dev>
In-Reply-To: <189838@nixpkgs.nixlore.dev>
References: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1366903141
X-GitHub-Login: p3t33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled on the same issue as OP and tried to solve by doing the two paths that worked here.

The first is by using withAllGrammars
`
 programs.neovim.plugins = [
   pkgs.vimPlugins.nvim-treesitter.withAllGrammars
 ];
`
 I took the settings from @jocelynthode 
 And after executing TSModuleInfo I can see that all(most of them) are installed.
 
The second path was by providing an alternative path and using pkgs.vimPlugins.nvim-treesitter. I was able to provide the languages I wanted and they were installed on the first time I started neovim. And executing TSModuleInfo showed them installed.
 
The issue is that I see zero efficient on neovim. I made sure that as part of the settings for the plugin highlight = {enable = true, }. As I said I copied the settings from @jocelynthode 

I am now not sure if there is some kind of a bug or It is me doing something wrong.
