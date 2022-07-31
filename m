From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpm: remove ncurses null override
Date: Sun, 31 Jul 2022 06:37:15 +0000
Message-ID: <183810.c1200360113@nixpkgs.nixlore.dev>
In-Reply-To: <183810@nixpkgs.nixlore.dev>
References: <183810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183810#issuecomment-1200360113
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4d47a0ef9003534c48f6275f3b31b2ca38720599 `gpm: remove ncurses null override (#183810)` somehow broke `w3m` in `staging`:

```
$ nix build -f. w3m -L
...
w3m> gcc  -I. -I. -g -O2 -I./libwc -I/nix/store/nzxhqf6dzhqwy72sg0b2qyvscr4i0cdv-openssl-1.1.1q-dev/include  -DHAVE_CONFIG_H -DAUXBIN_DIR=\"/nix/store/1rwpkdy595ls0882d6qii0ynz7563fid-w3m-0.5.3+git20190105/libexec/w3m\" -DCGIBIN_DIR=\"/nix/store/1rwpkdy595ls0882d6qii0ynz7563fid-w3m-0.5.3+git20190105/libexec/w3m/cgi-bin\" -DHELP_DIR=\"/nix/store/1rwpkdy595ls0882d6qii0ynz7563fid-w3m-0.5.3+git20190105/share/w3m\" -DETC_DIR=\"/nix/store/1rwpkdy595ls0882d6qii0ynz7563fid-w3m-0.5.3+git20190105/etc\" -DCONF_DIR=\"/nix/store/1rwpkdy595ls0882d6qii0ynz7563fid-w3m-0.5.3+git20190105/etc/w3m\" -DRC_DIR=\"~/.w3m\" -DLOCALEDIR=\"/nix/store/1rwpkdy595ls0882d6qii0ynz7563fid-w3m-0.5.3+git20190105/share/locale\" -o w3m main.o file.o buffer.o display.o etc.o search.o linein.o table.o local.o form.o map.o frame.o rc.o menu.o mailcap.o image.o symbol.o entity.o terms.o url.o ftp.o mimehead.o regex.o news.o func.o cookie.o history.o backend.o keybind.o anchor.o parsetagx.o tagtable.o istream.o version.o  -lm -lX11 -L. -lindep  -lgc -L./libwc -lwc -L/nix/store/sxgs416j8z3x9mj97939syyp8cv6064b-openssl-1.1.1q/lib -lssl -lcrypto -lssl -lcrypto -lgpm -ltinfo
w3m> /nix/store/dpxy5cr7cm0nch0qvq2qygs9jwnmhiy5-binutils-2.38/bin/ld: terms.o: in function `do_getch':
w3m> /build/source/terms.c:2174: undefined reference to `Gpm_Wgetch'
```
