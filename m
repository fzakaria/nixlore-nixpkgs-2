From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Mon, 29 Mar 2021 13:04:20 +0000
Message-ID: <97861.c809360046@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-809360046
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My setup:
```
      programs.gnupg = {
        agent.enable = true;
        agent.pinentryFlavor = "curses";
      };

```
Just changed from `gnome3` as the flavor to `curses`, and did the following:
```
$ sudo nixos-rebuild switch --flake "/etc/nixos#installed-host" --upgrade-all
$ systemctl --user restart gpg-agent
$ gpgconf --reload gpg-agent
$ gpg --import pgp-private-keys.asc # some random encrypted private key
gpg: key 4406E80E13CD656C: "Benjamin Bädorf (gitea) <gitea@benjaminbaedorf.eu>" not changed
gpg: key 4406E80E13CD656C/4406E80E13CD656C: error sending to agent: No pinentry
gpg: error building skey array: No pinentry
gpg: error reading 'pgp-private-keys.asc': No pinentry
gpg: import from 'pgp-private-keys.asc' failed: No pinentry
gpg: Total number processed: 0
gpg:              unchanged: 1
gpg:       secret keys read: 1
```
The gpg-agent _seems_ to be fine:
```
ps -ef | grep gpg
ben           4464  2027 0 15:00:40 ?     00:00:00 gpg-agent --supervised --pinentry-program /nix/store/4gs2gfx54j5g4lkyza9lr272bkqrwxz1-pinentry-1.1.0-curses/bin/pinentry
ben           4734 16395 0 15:03:46 pts/3 00:00:00 grep gpg
```
