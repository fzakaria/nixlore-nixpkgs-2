From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nnn fails to install on darwin (MacOS) because of archivemount dependency
Date: Sun, 18 Apr 2021 15:08:13 +0000
Message-ID: <119728.c822006474@nixpkgs.nixlore.dev>
In-Reply-To: <119728@nixpkgs.nixlore.dev>
References: <119728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119728#issuecomment-822006474
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in #118269.
```console
❯ nix-build -A nnn
these derivations will be built:
  /nix/store/6rwg101ybsgzvhiimrps0jzhvkk41yxi-nnn-3.6.drv
these paths will be fetched (0.15 MiB download, 0.64 MiB unpacked):
  /nix/store/ph6zv6q89acfwxvbf2fm45sh2m40zxsx-source
copying path '/nix/store/ph6zv6q89acfwxvbf2fm45sh2m40zxsx-source' from 'https://cache.nixos.org'...
building '/nix/store/6rwg101ybsgzvhiimrps0jzhvkk41yxi-nnn-3.6.drv'...
unpacking sources
unpacking source archive /nix/store/ph6zv6q89acfwxvbf2fm45sh2m40zxsx-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/4k9jawhj2d4jzh6n1p5qk63rrdnzxv48-bash-4.4-p23/bin/bash PREFIX=\$\(out\)
clang  -std=c11 -Wall -Wextra -Wshadow -O3 -D_DARWIN_C_SOURCE -I/nix/store/f7kn2avlfsn992klwywb2yjf9w2bsgzf-ncurses-6.2-dev/include  -o nnn src/nnn.c -lreadline -Wl,-search_paths_first -lncursesw
installing
install flags: SHELL=/nix/store/4k9jawhj2d4jzh6n1p5qk63rrdnzxv48-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
install -m 0755 -d /nix/store/v5zv928jr54yfvsxqvkw1hd9lrkq89qg-nnn-3.6/bin
install -m 0755 nnn /nix/store/v5zv928jr54yfvsxqvkw1hd9lrkq89qg-nnn-3.6/bin
install -m 0755 -d /nix/store/v5zv928jr54yfvsxqvkw1hd9lrkq89qg-nnn-3.6/share/man/man1
install -m 0644 nnn.1 /nix/store/v5zv928jr54yfvsxqvkw1hd9lrkq89qg-nnn-3.6/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/v5zv928jr54yfvsxqvkw1hd9lrkq89qg-nnn-3.6/share/man/
strip is /nix/store/z8d39gw4q90i97jlsilbad33siwh4yxd-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v5zv928jr54yfvsxqvkw1hd9lrkq89qg-nnn-3.6/bin
patching script interpreter paths in /nix/store/v5zv928jr54yfvsxqvkw1hd9lrkq89qg-nnn-3.6
/nix/store/v5zv928jr54yfvsxqvkw1hd9lrkq89qg-nnn-3.6
```
