From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Wed, 28 Dec 2022 05:12:16 +0000
Message-ID: <207758.c1366374085@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1366374085
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking about flushRuleset I don't know if it makes sense to have it always off by default. Perhaps the default could be dynamic based on whether or not .tables is being used? Or does that make things even more complicated?

I prefer to keep it off by default. This prevents deleting tables maintained by other programs like systemd, wg-quick, etc.

There's another problem that when the user switches to a profile with firewall disabled, the `nixos-fw` table remains.
Similar to this issue https://web.archive.org/web/20180605181330/https://github.com/NixOS/nixpkgs/issues/27510.
