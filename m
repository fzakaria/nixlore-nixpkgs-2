From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.markdown-preview-nvim doesn't build after an update because of a missing node dependency
Date: Tue, 31 May 2022 00:18:32 +0000
Message-ID: <175524.c1141553145@nixpkgs.nixlore.dev>
In-Reply-To: <175524@nixpkgs.nixlore.dev>
References: <175524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175524#issuecomment-1141553145
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by replacing `pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json` with an up to date file from https://github.com/iamcco/markdown-preview.nvim/blob/master/package.json.
However we should rather use a fixed version for the plugin to avoid `generated.nix` and `package.json` getting out of sync.
Maybe we can specify a tag in `vim-plugin-names` or use `overrides.nix` for that?
cc @AndersonTorres @teto
