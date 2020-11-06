From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgresql dbgsym version
Date: Fri, 06 Nov 2020 16:25:20 +0000
Message-ID: <103024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103024
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to be able to obtain a version of postgres including debug symbols.
(For people actually getting segfaults to properly report a backtrace for example. I know it doesn't seem like there are many bugs in postgres, but I'm actually running into on on version 13)

It's a matter of passing the flags `--enable-debug` when building from source.
so It seems that it should be another configure flag to add here https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/servers/sql/postgresql/default.nix#L51.
However I'm not sure what's the best way to go about it, since each version should have a dbgsym version associated.

perhaps just like version is inherited for every single package, add a `dbgsym` attribute that would be defined in each package and add a new dbgsym version of each package?
So far it seems to be what makes the most sense to me. I'm curious to have your opinion when you have a moment.

@ocharles @thoughtpolice @danbst @globin @marsam 

Let me know if I'm missing anything.

* homepage URL: postgresql.org/


PS: completely unrelated, but it seems there is a typo here
https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/servers/sql/postgresql/default.nix#L12
postgreql -> postgresql

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103024
