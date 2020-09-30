From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make slstatus able to patch from diff
Date: Wed, 30 Sep 2020 12:23:29 +0000
Message-ID: <96675.c701355706@nixpkgs.nixlore.dev>
In-Reply-To: <96675@nixpkgs.nixlore.dev>
References: <96675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96675#issuecomment-701355706
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> based on both apps i'll do the same here to slstatus and hoped it able to patch

As I tried to explain to you in previous post, your commit introduces no difference in the current `slstatus` derivation. Furthermore, it seems like you have not tested your proposal whatsoever.

> according to st which [you can look here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/st/default.nix) and dwm [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/window-managers/dwm/default.nix) both do use postpatch and was able to patch if i give an input diff there, in nix.config.st.patches = [ diff here ] or nix.config.dwm.patches = [ diff here ]

Like always, the devil is in the detail. Let's have a look at the top level package collection where the package derivations are called.


https://github.com/NixOS/nixpkgs/blob/1cbec3b6dfa5c3304918daad8ed5ce3e55e0b39c/pkgs/top-level/all-packages.nix#L23208-L23212
https://github.com/NixOS/nixpkgs/blob/1cbec3b6dfa5c3304918daad8ed5ce3e55e0b39c/pkgs/top-level/all-packages.nix#L20240-L20242
https://github.com/NixOS/nixpkgs/blob/1cbec3b6dfa5c3304918daad8ed5ce3e55e0b39c/pkgs/top-level/all-packages.nix#L7007-L7009

Both `st` and `dwm` override `patches` with `config.{st,dwm}.patches`. Such an entry is missing for `slstatus`, which only supports `config.slstatus.conf`. Thus, I would try to introduces `patches = config.slstatus.patches or [];` in the `all-packages.nix` file.
