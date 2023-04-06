From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: fails to connect to last.fm with DNS lookup failures
Date: Thu, 06 Apr 2023 13:38:31 +0000
Message-ID: <151550.c1499079768@nixpkgs.nixlore.dev>
In-Reply-To: <151550@nixpkgs.nixlore.dev>
References: <151550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151550#issuecomment-1499079768
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that because when using `systemd-resolved` `/etc/resolv.conf` is a symlink.

```zsh
% realpath /etc/resolv.conf
/run/systemd/resolve/stub-resolv.conf
```

In fact on most NixOS systems files in `/etc` are symlinks, so I wonder how this fix helped much at all.

Adding that path to the service config works around this issue.

```nix
systemd.services.navidrome.serviceConfig.BindReadOnlyPaths = ["/run/systemd/resolve/stub-resolv.conf"];
```
