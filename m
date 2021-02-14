From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Sun, 14 Feb 2021 14:04:17 +0000
Message-ID: <112145.c778782443@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-778782443
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only service using RemainAfterExit is acme-fixperms.service, which does not interact with webroot at all. There hasn't been any other services using that flag for a few months now, possibly never since the 20.09 release. There aren't (even before this PR, too) any references to paths under .well-known/ in any StateDirectory options either. My best guess right now is that systemd-tmpfiles did not correctly reload after you did nixos-rebuild and thus was trying to create the path. As per what @aanderse explained, and looking at the tmpfiles config before this PR, it would make sense (taken from my own system):
```
systemd-tmpfiles --cat-config | grep .well-known
d /var/lib/acme/acme-challenges/.well-known/acme-challenge - acme acme
```
