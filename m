From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder refusing to update
Date: Tue, 31 May 2022 16:30:02 +0000
Message-ID: <175611.c1142354393@nixpkgs.nixlore.dev>
In-Reply-To: <175611@nixpkgs.nixlore.dev>
References: <175611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175611#issuecomment-1142354393
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream functions returns a tristate (-1, 0, 1) while we return a bool. Our function is also semantically different, which is fine. If you can't come up with a reason to keep the length checks I'm for dropping them.

When should we update?
  - `to` is newer (`>`) than `from`

When shouldn't we update?
 -  `to` is the same (`=`) as `from`
 - `to` is older than (`<`) `from`

That's basically only updating when `to > from`, which is the return statement.
