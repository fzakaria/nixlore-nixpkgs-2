From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Sun, 19 Jul 2020 02:01:47 +0000
Message-ID: <93365.rc456848114@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456847436@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456847436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456848114
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/helptags.patch b/pkgs/applications/editors/spacevim/helptags.patch
> @@ -0,0 +1,18 @@
> [...]
> +index 16688680..fcafd6f7 100644
> +--- a/autoload/SpaceVim.vim
> ++++ b/autoload/SpaceVim.vim
> +@@ -1255,13 +1255,6 @@ function! SpaceVim#end() abort
> +     let &helplang = 'jp'
> +   endif
> +   ""
> +-  " generate tags for SpaceVim

@wsdjeg -- The way in which Nix operates is that the applications are stored in _/nix/store_ which is a **read-only** directory structure that is CAS (content addressable storage).

SpaceVim I found wants to generate the helptags in the same directory as the SpaceVim git directory which is read-only & would fail (_spacevim_root_dir) the way in which it is structured here.

At the moment I've disabled the help tag generation but maybe a better solution would be to generate the helptag docs in global_dir (i.e. SPACEVIM_DIR) which is read+write
