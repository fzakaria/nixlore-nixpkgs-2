From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate.nix: write /etc/updatedb.conf
Date: Sun, 28 Mar 2021 18:23:50 +0000
Message-ID: <117890.c808937211@nixpkgs.nixlore.dev>
In-Reply-To: <117890@nixpkgs.nixlore.dev>
References: <117890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117890#issuecomment-808937211
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.findutils` ignores `/etc/updatedb.conf`

one argument for findutils
is its 39 translations in `/nix/store/*-findutils-4.7.0/share/locale` (1.5MB)

bundle size
```
$ du -sh /nix/store/*-findutils-4.7.0/ /nix/store/*-mlocate-0.26/
2.2M    /nix/store/3fvzxz59gacagpwyzpfdiinc1yv46hw1-findutils-4.7.0/
768K    /nix/store/ffl1zynqxvnmyxd92wakk6jmcw5anb33-mlocate-0.26/
```
but we could do
```sh
source /etc/updatedb.conf # assume sh format key="val", not key = "val"
export PRUNEFS PRUNENAMES PRUNEPATHS PRUNE_BIND_MOUNTSFR
exec ${cfg.locate}/bin/updatedb
```
