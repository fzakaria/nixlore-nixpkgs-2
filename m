From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.vim: init (moved from vim-utils.nix)
Date: Tue, 20 Apr 2021 19:13:08 +0000
Message-ID: <119467.c823534172@nixpkgs.nixlore.dev>
In-Reply-To: <119467@nixpkgs.nixlore.dev>
References: <119467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119467#issuecomment-823534172
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things to watch out for:
- if you set configure.beforePlugins yourself, you will need to add `set nocompatible` too not to lose it
- `filetype indent plugin on | syn on` is not enabled anymore by default for the vim-plug installer: I dont think we should override vim defualts, at least not here since it is shared with neovim. Also sometimes it's enabled before plugins (pathogen etc,) which is not consistent.
