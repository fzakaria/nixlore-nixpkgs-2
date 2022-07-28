From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use lua derivation if it exists
Date: Thu, 28 Jul 2022 07:41:51 +0000
Message-ID: <178180.c1197782349@nixpkgs.nixlore.dev>
In-Reply-To: <178180@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180#issuecomment-1197782349
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For one, plenary-nvim is missing a data folder so filetype detection is broken. Also, this silently replaces the plugin definition with the luarocks version which does not necessarily match the src specified in buildNeovimPluginFrom2Nix. Case in point, plenary-nvim is now a year out of date since luarocks is not frequently updated.

These are valid concerns, overriding the specified src silently as done right now is bad.

>I think by default, we just want vim plugins to mirror latest github as that's what other vim package managers do.

Nix can do better though. We can use the rockspec from the repo instead of the one from luarocks so it's not necessarily the issue.

I will coordinate with tjdevries to update the rockspec on the server as a quickfix. 
I have a few neovim-related changes in the pipeline. Once those are merged, I'll look into it.
Are you thinking about this folder ? it seems quite new and I wonder why it's in a "data" folder https://github.com/nvim-lua/plenary.nvim/tree/master/data/plenary/filetypes, I 'll look into it.
