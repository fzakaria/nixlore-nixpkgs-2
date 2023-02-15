From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Wed, 15 Feb 2023 13:14:03 +0000
Message-ID: <215330.rc1107109259@nixpkgs.nixlore.dev>
In-Reply-To: <215330.patch.c4c6a6082b47@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev> <215330.patch.c4c6a6082b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#discussion_r1107109259
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -1175,3 +1174,4 @@ https://github.com/ziglang/zig.vim/,,
>  https://github.com/mickael-menu/zk-nvim/,HEAD,
>  https://github.com/troydm/zoomwintab.vim/,,
>  https://github.com/nanotee/zoxide.vim/,,
> +https://git.sr.ht/~soywod/himalaya-vim,,

I don't think you want this. If you update your Vim plugin for a major release and it's not merged yet to `nixpkgs`'s default branch (happens a lot, even if approved and ready), then downstream users will get into a broken state as the Vim plugins get updated on a regular schedule. You could either tack on a branch like `v1.x` that it's safe to pull updates from and not break, or it is manually updated in the `overrides.nix` in the Vim plugins folder.
