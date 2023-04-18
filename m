From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Tue, 18 Apr 2023 21:48:38 +0000
Message-ID: <222907.c1513832676@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1513832676
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sry for the confusion, these interfaces need to be documented something but before doing so I wanted to address the issue of lua configuration, (since this month, providers are set via lua, e.g. `"vim.g.loaded_${prog}_provider=0";`). Basically wrapNeovim is the legacy one which under the hood relies on wrapNeovimUnstable. As long as I was not sure about wrapNeovimUnstable interface, I didn't want to advertise/create a breaking change. It's a more powerful version of wrapNeovim that is used by home-manager to have more control over the config, but can also be used by nixpkgs users to generate various configs.
I dont have enough cycles to sort this out for nixos-23.05 so I would rather look at this PR after the release.
My main concern is how to handle the transition from the current
 ```
 makeNeovimConfig { plugins = [ { plugin=far-vim; config = "let g:far#source='rg'"; optional = false; } ]; }
 ``` 
 to lua. Should we have a hard breaking change and consider that "config" now contains lua code ? this would break everyone's setup. or add `luaConfig` or as in home-manager add "type = 'lua'; (which I've done here https://github.com/NixOS/nixpkgs/pull/170533 I dont like it, it's too complex IMO).

On my list after the release too:
 https://github.com/NixOS/nixpkgs/pull/223172
 
 
 NB: I fixed the tests, they dont hang anymore.
