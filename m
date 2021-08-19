From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Thu, 19 Aug 2021 12:23:17 +0000
Message-ID: <133984.c901870281@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-901870281
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a few fixes:
- [X] Restrict default `internal-ipnet=` to localhost, according to https://lists.sr.ht/~sircmpwn/sr.ht-dev/patches/11682
- [X] Remove workaround removing `X-Real-IP:`, this is [being fixed upstream](https://lists.sr.ht/~sircmpwn/sr.ht-dev/%3C20210819052935.cdx4pm5ddoygmvkb%40sourcephile.fr%3E#%3CCDNHABUMUHCO.29XPW7DAIOAHM@taiga%3E).
- [X] Create `/var/lib/sourcehut/gitsrht/repos` at `gitsrht.service` startup instead of failing services (including `sshd`, oops) because `BindPaths=` is currently not used with a failsafe `-`.
