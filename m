From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: revert bad update
Date: Wed, 17 Nov 2021 15:25:48 +0000
Message-ID: <146342.c971688147@nixpkgs.nixlore.dev>
In-Reply-To: <146342@nixpkgs.nixlore.dev>
References: <146342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146342#issuecomment-971688147
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `update.py` redownload everything to compute the hash or only the plugins that were actually updated?

If I'm not wrong [the script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/update.py) just iterates over [vim-plugin-names](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/vim-plugin-names) and generates nix expressions for each, so it likely checks everything in order to know what to update. The details are in [`pluginupdate.py`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/pluginupdate.py).
