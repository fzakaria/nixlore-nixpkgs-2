From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Sun, 26 Mar 2023 00:51:30 +0000
Message-ID: <222907.c1483960133@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1483960133
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for looking into it. 
One has to keep in mind that sometimes we want to wrap a few settings in the file
https://github.com/NixOS/nixpkgs/blob/c842de8cb731792009dc5efb0e3784b42d5f074e/pkgs/applications/editors/neovim/utils.nix#L111 so the approach I would recommand is to move all to lua, including these wrapped commands and if you detect vimrc settings, then you source a vimscript file as is done in home-manager:
https://github.com/nix-community/home-manager/blob/cf662b6c98a0da81e06066fff0ecf9cbd4627727/modules/programs/neovim.nix#L401

I like that you kept both vimscript and lua (we must for backwards compatibility). The new setting should be documented as well.
If you use home-manager please check this PR doesn't break it (if it does we can update home-manager no problem, but I dont think that's necessary). 

NB: ha for neovim.tests.run_nvim_with_ftplugin I've noticed it hanging as well.
