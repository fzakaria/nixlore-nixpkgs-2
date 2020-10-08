From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] monero{,-gui}: 0.16.0.3 -> 0.17.0.1
Date: Thu, 08 Oct 2020 00:40:30 +0000
Message-ID: <99662.c705265647@nixpkgs.nixlore.dev>
In-Reply-To: <99662@nixpkgs.nixlore.dev>
References: <99662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99662#issuecomment-705265647
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pretty much had to restart from scratch: I figured monero was using a bundled library instead of our own, which failed to build on non-x86-64 systems. So, I patched monero to use ours and reused the patched sources in monero-gui as well.

Also, the architecture string has to be manually specified using -DARCH. I hardcoded the most common ones because it looks like they are different from the one in lib.platforms and I don't how else to get them.

Now both monero and monero-gui should build at least on i686-linux, x86_64-linux and aarch64-linux.
