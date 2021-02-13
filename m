From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Sat, 13 Feb 2021 10:50:29 +0000
Message-ID: <112891.c778598844@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-778598844
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp `/etc/systemd/system` is a symlink to a store path:
```
realpath /etc/systemd/system
# => /nix/store/7gs...-system-units
namei /etc/systemd/system
```
How is it possible to mutably write to `/etc/systemd/system`?
