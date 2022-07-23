From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: remove vim-addon-manager support
Date: Sat, 23 Jul 2022 17:24:17 +0000
Message-ID: <179039.c1193159444@nixpkgs.nixlore.dev>
In-Reply-To: <179039@nixpkgs.nixlore.dev>
References: <179039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179039#issuecomment-1193159444
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for taking the time to reply.

> You need to understand that maintaining 4+ managers should be no brainer
> if plugins are standard plugins thus just augment runtimepath+= and are happy.

I've helped with maintaining the (neo)vim nixpkgs infra for a few years and I find this untrue. I've changed (ie., shortened) the path towards nixpkgs-installed and it broke vim-plug. Now I want to associate a specific config to a plugin but it meant updating the 4 package managers which is painful for me. I tried to do so and was able for the others but because vam is so confidential (sorry but I've never met anyone using it, and there was no nixpkgs complaint since its removal, there might be in the next stable release though), I could not muster the courage to do so. So much choice is also not great for 
 the users : why 4 different package managers ? when in the end I won't leverage these plugin managers features because nix already does everything.

if these plugin managers were just maintaing runtimepath then nixpkgs doesn't need them. 
vam does a lot more than maintaining runtimepath though as shown in the doc: `{'filetype_regex': '\%(vim)$', 'names': ['reload', 'vim-dev-plugin']}`. The nixpkgs vam doc shows it's a magnitude more complex than the other approaches (since it does more).
I would like to maintain a single "vimrcContent" path, and then your vam code could just generate the inputs for "vimrcContent".

Like you I am also interested in plugin dependencies, and I have something working that I presented here: 
https://teto.github.io/posts/2022-06-22-neovim-plugin-luarocks-2.html
One thing to help maintainers create a package out of their plugin is https://github.com/teto/vim2rockspec; it generates a rockspec from their plugin repository. There is an extracost for the maintainer who now has to maintain a package on luarocks (it doesn't have to be lua, a viml plugin could be hosted there) but the whole community could enjoy plugin dependency resolution with an existing working infrastructure.
For this to be successful I would need packer.nvim to better support luarocks install though but I am hopeful.
