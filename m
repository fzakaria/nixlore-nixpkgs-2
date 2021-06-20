From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-powerlevel10k broken with latest update
Date: Sun, 20 Jun 2021 21:55:51 +0000
Message-ID: <101946.c864616728@nixpkgs.nixlore.dev>
In-Reply-To: <101946@nixpkgs.nixlore.dev>
References: <101946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101946#issuecomment-864616728
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It seems this same issue has appeared on latest master:~~
Edit: saw it was already fixed on `master`, not yet merged to `nixos-unstable`
logs
```
...
    +_gitstatus_set_daemon_p9k_:1> _gitstatus_zsh_daemon=/nix/store/w7wqb0yrxc6xy7qm9d2a1mvgcjxmr3q4-gitstatus-1.3.1/bin/gitstatusd 
    +_gitstatus_set_daemon_p9k_:2> _gitstatus_zsh_version=v1.5.1 
    +_gitstatus_set_daemon_p9k_:3> _gitstatus_zsh_downloaded=0 
    +_gitstatus_install_main:157> return
    +_gitstatus_daemon_p9k_:49> [[ -n /nix/store/w7wqb0yrxc6xy7qm9d2a1mvgcjxmr3q4-gitstatus-1.3.1/bin/gitstatusd ]]
    +_gitstatus_daemon_p9k_:50> [[ -n v1.5.1 ]]
    +_gitstatus_daemon_p9k_:51> [[ 0 == [01] ]]
    +_gitstatus_daemon_p9k_:53> ((  UID == EUID  ))
    +_gitstatus_daemon_p9k_:54> local home=/home/admin
    +_gitstatus_daemon_p9k_:62> [[ -x /nix/store/w7wqb0yrxc6xy7qm9d2a1mvgcjxmr3q4-gitstatus-1.3.1/bin/gitstatusd ]]
    +_gitstatus_daemon_p9k_:63> HOME=/home/admin /nix/store/w7wqb0yrxc6xy7qm9d2a1mvgcjxmr3q4-gitstatus-1.3.1/bin/gitstatusd -G v1.5.1 -s -1 -u -1 -d -1 -c -1 -m -1 -v DEBUG -t 16
    Version mismatch. Wanted (pattern): "v1.5.1". Actual: "v1.3.1".
    +_gitstatus_daemon_p9k_:64> local -i ret=11
    +_gitstatus_daemon_p9k_:65> [[ 11 == (0|129|130|131|137|141|143|159) ]]
    +_gitstatus_daemon_p9k_:68> ((  ! _gitstatus_zsh_downloaded  ))
    +_gitstatus_daemon_p9k_:69> [[ 1 == (|-|+)<1-> ]]
    +_gitstatus_daemon_p9k_:70> [[ /nix/store/w7wqb0yrxc6xy7qm9d2a1mvgcjxmr3q4-gitstatus-1.3.1/bin/gitstatusd == /home/admin/.cache/gitstatus/* ]]
    +_gitstatus_daemon_p9k_:71> return
    +_gitstatus_daemon_p9k_:84> local -i ret=1
    +_gitstatus_daemon_p9k_:85> zf_rm -f -- /tmp/gitstatus.POWERLEVEL9K.1000.4868.1624225441.2.lock /tmp/gitstatus.POWERLEVEL9K.1000.4868.1624225441.2.fifo
    +_gitstatus_daemon_p9k_:86> kill -- -5045
```
