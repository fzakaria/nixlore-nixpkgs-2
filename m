From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.18.2 -> 1.18.4
Date: Mon, 28 Aug 2023 13:54:50 +0000
Message-ID: <155414.c1695745284@nixpkgs.nixlore.dev>
In-Reply-To: <155414@nixpkgs.nixlore.dev>
References: <155414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155414#issuecomment-1695745284
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't work with unlock scripts provided not by modemmanager.

Various machines (like recent ThinkPads) started shipping their own custom (binary-only) unlock scripts, and ask you to drop a symlink / copy them to `/etc/ModemManager/fcc-unlock.d`.

We should probably not use a glob here, but explicitly list the ones provided by modemmanager, so out-of-tree modules can also use `environment.etc."ModemManager/fcc-unlock.d/foo"` to point to these unlock scripts.

@jwygoda @jtojnar do you have any opinions on that? Happy to send a PR moving things around :-)
