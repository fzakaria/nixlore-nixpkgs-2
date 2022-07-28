From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: use lua derivation if it exists
Date: Thu, 28 Jul 2022 06:37:24 +0000
Message-ID: <178180.c1197726116@nixpkgs.nixlore.dev>
In-Reply-To: <178180@nixpkgs.nixlore.dev>
References: <178180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178180#issuecomment-1197726116
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this causes a number of problems. For one, `plenary-nvim` is missing a `data` folder so filetype detection is broken. Also, this silently replaces the plugin definition with the `luarocks` version which does not necessarily match the `src` specified in `buildNeovimPluginFrom2Nix`. Case in point, `plenary-nvim` is now a year out of date since `luarocks` is not frequently updated.

I think by default, we just want vim plugins to mirror latest github as that's what other vim package managers do.
