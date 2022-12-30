From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: add systemd.user.tmpfiles.rules, systemd.user.tmpfiles.users.<name>.rules
Date: Fri, 30 Dec 2022 10:17:29 +0000
Message-ID: <207468.c1367840132@nixpkgs.nixlore.dev>
In-Reply-To: <207468@nixpkgs.nixlore.dev>
References: <207468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207468#issuecomment-1367840132
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc/xdg` is not in systemd's `$XDG_CONFIG_DIRS`. But `/run/current-system/sw/etc/xdg` and `/etc/profiles/per-user/$USER/etc/xdg` are, which are linked from installed packages. So we can use `environment.systemPackages` for rules for all users and `users.users.$USER.packages` for per-user rules.
