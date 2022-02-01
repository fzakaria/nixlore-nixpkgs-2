From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `.../vim-plugins/update.py` sometimes changes hash and nothing else
Date: Tue, 01 Feb 2022 00:21:21 +0000
Message-ID: <157609.c1026345189@nixpkgs.nixlore.dev>
In-Reply-To: <157609@nixpkgs.nixlore.dev>
References: <157609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157609#issuecomment-1026345189
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably this as the script is running on darwin:
```
❯ git clone https://github.com/flazz/vim-colorschemes.git
Cloning into 'vim-colorschemes'...
remote: Enumerating objects: 1828, done.
remote: Total 1828 (delta 0), reused 0 (delta 0), pack-reused 1828
Receiving objects: 100% (1828/1828), 1.93 MiB | 5.79 MiB/s, done.
Resolving deltas: 100% (615/615), done.
warning: the following paths have collided (e.g. case-sensitive paths
on a case-insensitive filesystem) and only one from the same
colliding group is in the working tree:

  'colors/darkBlue.vim'
  'colors/darkblue.vim'
```

Nix does hack around so it can be cached it but that doesn't help here as the script is regenerated the hash from the upstream repo.

Current hash on linux:
```
❯ fd darkblue $(nix-build -A vimPlugins.vim-colorschemes.src)
/nix/store/2r0hrjgnhb8nyf5zh0gn8xwyqxazrg9f-source/colors/darkBlue.vim
/nix/store/2r0hrjgnhb8nyf5zh0gn8xwyqxazrg9f-source/colors/darkblue.vim
/nix/store/2r0hrjgnhb8nyf5zh0gn8xwyqxazrg9f-source/colors/darkblue2.vim
```
Current hash on darwin:
```
❯ fd darkblue $(nix-build -A vimPlugins.vim-colorschemes.src)
/nix/store/2r0hrjgnhb8nyf5zh0gn8xwyqxazrg9f-source/colors/darkBlue.vim
/nix/store/2r0hrjgnhb8nyf5zh0gn8xwyqxazrg9f-source/colors/darkblue.vim~nix~case~hack~1
/nix/store/2r0hrjgnhb8nyf5zh0gn8xwyqxazrg9f-source/colors/darkblue2.vim
```
Updated hash on darwin:
```
❯ fd darkblue $(nix-build -A vimPlugins.vim-colorschemes.src)
/nix/store/5h2x6n1y8h11y4gsa51lx1ri5sns2xpr-source/colors/darkblue.vim
/nix/store/5h2x6n1y8h11y4gsa51lx1ri5sns2xpr-source/colors/darkblue2.vim
```
