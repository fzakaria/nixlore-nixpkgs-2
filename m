From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qutebrowser: 2.5.4 -> 3.0.0"
Date: Sat, 26 Aug 2023 20:50:01 +0000
Message-ID: <251660.c1694499288@nixpkgs.nixlore.dev>
In-Reply-To: <251660@nixpkgs.nixlore.dev>
References: <251660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251660#issuecomment-1694499288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version 3.0.0 still supports Qt 5.15. Can we add a `qutebrowser-qt5` variant instead?

One step at a time:

- https://github.com/NixOS/nixpkgs/pull/251667

It's better to use [`stdenv.isAvailable`](https://github.com/NixOS/nixpkgs/pull/245322) to detect the newest usable version of QT automatically so we don't have to junk up the top-level namespace with all these extra package names.  Since `stdenv.isAvailable` isn't merged yet we can use `meta.broken` in the meantime.
